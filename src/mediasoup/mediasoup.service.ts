import { IWorker } from './interface/media-resources.interfaces';
import { Injectable, OnModuleInit } from '@nestjs/common';
import * as mediasoup from 'mediasoup';
import * as os from 'os';

@Injectable()
export class MediasoupService implements OnModuleInit {
  private nextWorkerIndex = 0;
  private workers: IWorker[] = [];

  // 🚀 [추가 1] 초기화 완료를 알리기 위한 Promise와 Resolver 정의
  private initResolve: () => void;
  public readonly initializationDone: Promise<void>;

  constructor() {
    // 🚀 [추가 2] 생성자에서 Promise 초기화 (Pending 상태)
    this.initializationDone = new Promise((resolve) => {
      this.initResolve = resolve;
    });
  }

  /**
   * create mediasoup workers on module init
   */
  public async onModuleInit() {
    const numWorkers = os.cpus().length;
    console.log(`⚙️ [Mediasoup] CPU 코어 수(${numWorkers})에 맞춰 워커 생성을 시작합니다...`);

    for (let i = 0; i < numWorkers; ++i) {
      await this.createWorker();
    }

    // 🚀 [추가 3] 워커 생성이 모두 끝난 후 완료 신호 보내기
    this.initResolve();
    console.log('✅ [MediasoupService] 모든 워커 생성 완료! (Ready to create rooms)');
  }

  // private async createWorker() {
  //   const worker = await mediasoup.createWorker({
  //     rtcMinPort: 20000, // 포트 범위는 환경에 맞게 조정하세요 (예: 20000~40000)
  //     rtcMaxPort: 40000,
  //   });

  //   worker.on('died', () => {
  //     console.error('mediasoup worker has died');
  //     setTimeout(() => process.exit(1), 2000);
  //   });

  //   this.workers.push({ worker, routers: new Map() });
  //   return worker;
  // }



  private async createWorker() {
    // ✅ Railway 환경 감지
    const isRailway = !!process.env.RAILWAY_ENVIRONMENT;
    
    // 환경에 따른 워커 설정
    const workerSettings: mediasoup.types.WorkerSettings = isRailway
      ? {
          // 🚂 Railway: UDP 포트 범위 설정 불필요 (TCP 위주 사용)
          logLevel: 'warn' as mediasoup.types.WorkerLogLevel,
          logTags: ['info', 'ice', 'dtls', 'rtp', 'srtp', 'rtcp'] as mediasoup.types.WorkerLogTag[],
        }
      : {
          // 🏠 Local: UDP 포트 범위 지정
          logLevel: 'debug' as mediasoup.types.WorkerLogLevel,
          logTags: ['info', 'ice', 'dtls', 'rtp', 'srtp', 'rtcp'] as mediasoup.types.WorkerLogTag[],
          rtcMinPort: 20000,
          rtcMaxPort: 40000,
        };

    console.log(`🔧 [Mediasoup] Worker 설정: ${isRailway ? 'Railway (TCP only)' : 'Local (UDP)'}`);

    const worker = await mediasoup.createWorker(workerSettings);

    worker.on('died', () => {
      console.error('❌ [Mediasoup] Worker has died. Exiting in 2s...');
      setTimeout(() => process.exit(1), 2000);
    });

    this.workers.push({ worker, routers: new Map() });
    return worker;
  }
  public getWorker() {
    // ⚠️ 안전장치: 워커가 없을 때 에러 방지
    if (this.workers.length === 0) {
      throw new Error('No Mediasoup workers available yet!');
    }
    const worker = this.workers[this.nextWorkerIndex].worker;
    this.nextWorkerIndex = (this.nextWorkerIndex + 1) % this.workers.length;
    return worker;
  }
}