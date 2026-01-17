// src/mediasoup/transport/transport.interface.ts

import {
  DtlsParameters,
  IceCandidate,
  IceParameters,
} from 'mediasoup/node/lib/types'; // 필요한 mediasoup 타입 임포트

// mediasoup-client의 createSendTransport/createRecvTransport가 기대하는 옵션과 일치하도록 정의합니다.
// 이 인터페이스는 서버에서 생성된 Transport의 정보를 클라이언트에 전달하는 용도입니다.
export interface ITransportOptions {
  id: string; // Transport ID (필수)
  iceParameters: IceParameters; // ICE 파라미터
  iceCandidates: IceCandidate[]; // ICE 후보들
  dtlsParameters: DtlsParameters; // DTLS 파라미터
  sctpParameters?: any; // === 중요: 이 속성이 누락되어 있었습니다! 이제 포함됩니다. ===
  // 기타 필요한 Transport 관련 옵션들 (예: iceGatheringState, connectionState 등은 실시간 상태이므로 옵션에 포함하지 않음)
}

// NOTE: ITransport는 src/mediasoup/interface/media-resources.interfaces.ts에 정의되어 있습니다.
// 따라서 이 파일에 중복 정의하지 않습니다.