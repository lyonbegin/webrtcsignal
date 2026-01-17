// src/mediasoup/producer-consumer/producer-consumer.interface.ts

import { RtpParameters, RtpCapabilities, MediaKind, SctpCapabilities, SctpStreamParameters } from 'mediasoup/node/lib/types';

export interface IProduceParams {
  roomId: string;
  peerId: string;
  kind: MediaKind; // 'audio' | 'video'
  rtpParameters: RtpParameters;
  transportId: string;
  appData?: any; // appData 속성 추가
}

export interface IConsumeParams {
  roomId: string;
  peerId: string;
  producerId: string;
  rtpCapabilities: RtpCapabilities;
  transportId: string;
}

// === DataChannel 관련 인터페이스 추가 시작 ===
// IProduceDataParams는 클라이언트에서 서버로 DataProducer 생성 요청 시 전달될 파라미터 정의
export interface IProduceDataParams { // export 키워드 추가
  roomId: string;
  peerId: string;
  transportId: string;
  // 클라이언트에서 SctpStreamParameters 타입을 직접 생성하여 보낸다고 가정
  sctpStreamParameters: SctpStreamParameters;
  label?: string;
  protocol?: string;
  appData?: any;
}

// IConsumeDataParams는 클라이언트에서 서버로 DataConsumer 생성 요청 시 전달될 파라미터 정의
export interface IConsumeDataParams { // export 키워드 추가
  roomId: string;
  peerId: string;
  transportId: string;
  dataProducerId: string;
  // label, protocol, appData는 DataConsumer 생성 시 필요할 수 있으나, Mediasoup 내부적으로 producerId를 통해 참조 가능
  // 필요시 서버에서 DataProducer의 정보를 가져와 사용
}
// === DataChannel 관련 인터페이스 끝 ===