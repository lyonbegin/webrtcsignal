import {
  IConsumer,
  IProducer,
  ITransport,
} from '../interface/media-resources.interfaces';

// Mediasoup DataProducer 및 DataConsumer 타입 임포트 추가
import { Socket } from 'socket.io'; // Socket 타입 import 필요
import { DataProducer, DataConsumer } from 'mediasoup/node/lib/types';

export interface Peer {
  id: string;
  clientSocket: Socket; // <-- 이 속성을 명시적으로 추가해야 합니다.
  roomId: string;
   userInfo?: {  // 🆕 추가
    userId: string;
    nickname: string;
    profileColor: string;
    iconSvg: string;
  };
  transports: Map<string, ITransport>;
  producers: Map<string, IProducer>;
  consumers: Map<string, IConsumer>;
  // === DataProducer, DataConsumer 맵 추가 시작 ===
  dataProducers?: Map<string, { dataProducer: DataProducer }>; // 이 피어가 생성한 DataProducer들을 저장합니다.
  dataConsumers?: Map<string, { dataConsumer: DataConsumer }>; // 이 피어가 소비하는 DataConsumer들을 저장합니다.
  // === DataProducer, DataConsumer 맵 추가 끝 ===
}