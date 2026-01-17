import { IRouter } from '../interface/media-resources.interfaces';
import { Peer } from './peer.interface';
import * as mediasoup from 'mediasoup';
import { Router } from 'mediasoup/node/lib/types'; // Mediasoup Router 타입 임포트

export interface IRoom {
  id: string;
   router: { router: Router<any> }; 
  peers: Map<string, Peer>;
   sctpCapabilities: mediasoup.types.SctpCapabilities; 
}
