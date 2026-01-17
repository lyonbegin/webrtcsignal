// src/common/interfaces.ts

import { MediaKind, RtpParameters } from 'mediasoup/node/lib/types';

// 클라이언트로 전송될 Consumer 데이터의 인터페이스 정의
export interface IClientConsumerData {
  id: string;
  producerId: string;
  kind: MediaKind;
  rtpParameters: RtpParameters;
  appData?: any;
}