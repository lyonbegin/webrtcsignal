// src/mediasoup/transport/transport.service.ts
import { Injectable } from '@nestjs/common';


import { RoomService } from '../room/room.service'; // RoomService 경로 확인
import { ITransportOptions } from './transport.interface'; // ITransportOptions 경로 확인
import { WebRtcTransport } from 'mediasoup/node/lib/types';
import { webRtcTransport_options } from '../media.config'; // media.config 경로 확인
import { Socket } from 'socket.io'; // Socket 타입 import 추가
import * as dns from 'dns';
import * as util from 'util';
const lookup = util.promisify(dns.lookup);

@Injectable()
export class TransportService {

  private ipCache = new Map<string, { ip: string; timestamp: number }>();
  private readonly CACHE_TTL = 5 * 60 * 1000; // 5분

  constructor(
 
    private readonly roomService: RoomService) {}

  /**
   * ✅ 도메인을 IP로 변환 (캐시 사용)
   */
  private async resolveToIp(domain: string): Promise<string> {
    // 캐시 확인
    const cached = this.ipCache.get(domain);
    if (cached && Date.now() - cached.timestamp < this.CACHE_TTL) {
      console.log(`🔄 [DNS] Using cached IP for ${domain}: ${cached.ip}`);
      return cached.ip;
    }

    // DNS 조회
    try {
      const { address } = await lookup(domain, { family: 4 }); // IPv4만 사용
      console.log(`🔍 [DNS] Resolved ${domain} → ${address}`);
      
      // 캐시 저장
      this.ipCache.set(domain, { ip: address, timestamp: Date.now() });
      
      return address;
    } catch (error) {
      console.error(`❌ [DNS] Failed to resolve ${domain}:`, error.message);
      throw new Error(`Cannot resolve domain: ${domain}`);
    }
  }

  public async createWebRtcTransport(
    roomId: string,
    peerId: string,
    direction: 'send' | 'recv',
    client: Socket,
  ): Promise<ITransportOptions> {
    const room = this.roomService.getRoom(roomId);
    if (!room) {
      throw new Error(`Room ${roomId} not found`);
    }

    // ============================================================
    // ✅ [Railway 통합] 환경 감지 및 Transport 옵션 동적 설정
    // ============================================================
    
    // 1. 환경 감지
    const isRailway = !!process.env.RAILWAY_ENVIRONMENT;

    // 2. IP 설정 (✅ DNS Lookup 적용)
    let announcedIp = '127.0.0.1'; // 기본값

    if (isRailway) {
      // Railway 도메인 가져오기
      const domain = process.env.RAILWAY_PUBLIC_DOMAIN?.replace(/^https?:\/\//, '') 
                     || process.env.RAILWAY_STATIC_URL?.replace(/^https?:\/\//, '')
                     || 'webrtcsignal-production.up.railway.app';
      
      // ✅ 도메인을 실제 숫자 IP로 변환
      try {
        announcedIp = await this.resolveToIp(domain);
      } catch (error) {
        console.error(`❌ [Transport] DNS lookup failed for ${domain}, using fallback`);
        // Fallback: 도메인 그대로 사용 (비권장이지만 일단 시도)
        announcedIp = domain;
      }
    } else if (process.env.MEDIASOUP_ANNOUNCED_IP) {
      // 로컬 환경
      announcedIp = process.env.MEDIASOUP_ANNOUNCED_IP;
    }

    const listenIps = [
      {
        ip: '0.0.0.0',
        announcedIp: announcedIp, // ✅ 이제 숫자 IP!
      },
    ];

    // 3. Transport 옵션 설정
    const transportOptions: any = {
      listenIps: listenIps,
      // ✅ Railway: UDP 끄기, TCP만 사용
      enableUdp: !isRailway,   
      enableTcp: true,         
      preferUdp: !isRailway,
      preferTcp: isRailway,    // ✅ Railway에서는 TCP 우선
      // 대역폭 설정
      initialAvailableOutgoingBitrate: 1000000,
      minimumAvailableOutgoingBitrate: 600000,
      maxSctpMessageSize: 262144,
      maxIncomingBitrate: 1500000,
      // SCTP (DataChannel용)
      enableSctp: true,
      numSctpStreams: { OS: 1024, MIS: 1024 },
      // AppData
      appData: {
        peerId,
        clientDirection: direction,
      },
    };

    console.log(`🔧 [Transport] Creating ${direction} transport for ${peerId}:`, {
      environment: isRailway ? 'Railway (TCP only)' : 'Local (UDP+TCP)',
      enableUdp: transportOptions.enableUdp,
      enableTcp: transportOptions.enableTcp,
      announcedIp: announcedIp,  // ✅ 로그에 실제 IP 표시
    });

    // ============================================================
    // Transport 생성
    // ============================================================

    const transport: WebRtcTransport = await room.router.router.createWebRtcTransport(transportOptions);

    // ✅ Transport 이벤트 리스너 추가 (디버깅용)
    transport.on('dtlsstatechange', (dtlsState) => {
      console.log(`🔐 [Transport] DTLS state changed to ${dtlsState} for ${peerId}`);
      if (dtlsState === 'closed') {
        console.log(`🔒 [Transport] ${direction} transport closed for ${peerId}`);
      }
    });

    transport.on('icestatechange', (iceState) => {
      console.log(`🧊 [Transport] ICE state changed to ${iceState} for ${peerId}`);
    });

    transport.on('@close', () => {
      console.log(`❌ [Transport] ${direction} transport closed for ${peerId}`);
    });

    // Peer 추가
    this.roomService.addPeerToRoom(roomId, peerId, client);
    
    const peer = room.peers.get(peerId);
    if (!peer) {
      throw new Error(`Peer ${peerId} not found after addPeerToRoom`);
    }
    
    peer.transports.set(transport.id, { transport, type: direction });

    // 클라이언트로 전달할 옵션
    const options: ITransportOptions = {
      id: transport.id,
      iceParameters: transport.iceParameters,
      iceCandidates: transport.iceCandidates,
      dtlsParameters: transport.dtlsParameters,
      sctpParameters: transport.sctpParameters,
    };

    console.log(`✅ [Transport] Created ${direction} transport (ID: ${transport.id.substring(0, 8)}...)`, {
      iceCandidatesCount: transport.iceCandidates.length,
      iceCandidates: transport.iceCandidates.map(c => ({
        ip: c.ip,
        port: c.port,
        protocol: c.protocol,
        type: c.type,
      })),
    });
    
    return options;
  }
}
