// src/mediasoup/interface/media-resources.interfaces.ts

import * as mediasoup from 'mediasoup';
import {
  Consumer,
  Producer,
  Router,
  WebRtcTransport,
  Worker,
  MediaKind, // MediaKind 임포트 추가 (IClientConsumerData용)
  RtpCapabilities, // RtpCapabilities 임포트 추가 (IClientConsumerData용)
  RtpParameters, // RtpParameters 임포트 추가 (IClientConsumerData용)
} from 'mediasoup/node/lib/types';

export interface ITransportData {
  isConsumer?: boolean;
  roomId?: string;
  socketId?: string;
  produceSocketId?: string;
}

export interface TransportConnectData {
  dtlsParameters: mediasoup.types.DtlsParameters;
  isConsumer: boolean;
}

export interface IWorker {
  worker: Worker;
  routers: Map<string, Router>;
}

export interface IRouter {
  router: Router;
}

// === ITransport 인터페이스 수정: type 속성 추가 ===
export interface ITransport {
  transport: WebRtcTransport;
  type: 'send' | 'recv'; // 'send' 또는 'recv' 타입 명시
}
// === ITransport 인터페이스 수정 끝 ===

export interface IProducer {
  producer: Producer;
}

export interface IConsumer {
  consumer: Consumer;
}

// 클라이언트로 전송될 Consumer 데이터의 인터페이스 정의 (만약 src/common/interfaces에 있다면 제거 가능)
// 현재 오류 메시지에 따르면 이 파일에 IClientConsumerData가 없어서 SignalingGateway가 에러를 낼 수 있으므로 여기에 포함
export interface IClientConsumerData {
  id: string;
  producerId: string;
  kind: MediaKind;
  rtpParameters: RtpParameters;
  appData?: any;
}