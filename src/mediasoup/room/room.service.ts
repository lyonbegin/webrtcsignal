// src/mediasoup/room/room.service.ts
import { mediaCodecs } from './../media.config';
import { Injectable } from '@nestjs/common';
import { IRoom } from './room.interface'; // IRoom 인터페이스 경로 확인
import { MediasoupService } from '../mediasoup.service';
import { Socket } from 'socket.io'; // Socket 타입 import 추가
import { Peer } from './peer.interface'; // Peer 인터페이스 import 경로 확인
import * as mediasoup from 'mediasoup'; // mediasoup 타입 import

const SERVER_SCTP_CAPABILITIES: mediasoup.types.SctpCapabilities = {
  numStreams: { OS: 1024, MIS: 1024 }, // OS: Outbound Streams, MIS: Max Inbound Streams
};
@Injectable()
export class RoomService {
  private rooms: Map<string, IRoom> = new Map();
  constructor(private readonly mediasoupService: MediasoupService) {}

  public async createRoom(roomId: string): Promise<IRoom> {
    if (this.rooms.has(roomId)) {
      return this.rooms.get(roomId);
    }

    const worker = this.mediasoupService.getWorker();
    const router = await worker.createRouter({ mediaCodecs });
    const newRoom: IRoom = {
      id: roomId,
      router: { router }, // room.router.router로 접근하는 것을 반영하여 래핑된 객체로 가정
      peers: new Map(),
         sctpCapabilities:SERVER_SCTP_CAPABILITIES, 
    };
    this.rooms.set(roomId, newRoom);

    // console.log(`>> router created for room ${roomId}`);
    return newRoom;
  }

  public getRoom(roomId: string): IRoom | undefined {
    return this.rooms.get(roomId);
  }

  public removeRoom(roomId: string): void {
    const room = this.rooms.get(roomId);
    if (room && room.router && room.router.router) {
      room.router.router.close(); // room.router.router로 접근
      console.log(`>> router for room ${roomId} closed.`);
    }
    this.rooms.delete(roomId);
  }

  public getRoomIds(): string[] {
    return Array.from(this.rooms.keys());
  }

  /**
   * 방에 피어를 추가합니다.
   * @param roomId 피어를 추가할 방의 ID
   * @param peerId 추가할 피어의 ID
   * @param client 연결된 Socket 인스턴스 (새로 추가됨)
   */

public addPeerToRoom(roomId: string, peerId: string, client: Socket, userInfo?: any): void { // 🆕 userInfo 추가
    const room = this.rooms.get(roomId);
    if (!room) {
        throw new Error(`Room ${roomId} not found`);
    }

    if (!room.peers.has(peerId)) {
        // 새로운 Peer 객체 생성
        const newPeer: Peer = {
            id: peerId,
            clientSocket: client,
            roomId: roomId,
            userInfo: userInfo || null,  // 🆕 userInfo 추가
            transports: new Map(),
            producers: new Map(),
            consumers: new Map(),
            dataProducers: new Map(),
            dataConsumers: new Map(),
        };

        room.peers.set(peerId, newPeer);
        // console.log(`Peer ${peerId} added to room ${roomId} with userInfo:`, userInfo);
    } else {
        // console.log(`Peer ${peerId} already in room ${roomId}. Updating existing peer properties.`);
        const existingPeer = room.peers.get(peerId);
        
        // 기존 Peer 업데이트
        existingPeer.clientSocket = client;
        existingPeer.userInfo = userInfo || existingPeer.userInfo;  // 🆕 userInfo 업데이트
        
        if (!existingPeer.roomId) existingPeer.roomId = roomId;
        if (!existingPeer.transports) existingPeer.transports = new Map();
        if (!existingPeer.producers) existingPeer.producers = new Map();
        if (!existingPeer.consumers) existingPeer.consumers = new Map();
        if (!existingPeer.dataProducers) existingPeer.dataProducers = new Map();
        if (!existingPeer.dataConsumers) existingPeer.dataConsumers = new Map();
        
        // console.log(`Peer ${peerId} userInfo updated:`, existingPeer.userInfo);
    }
}


 public removePeerFromRoom(roomId: string, peerId: string) {
    const room = this.rooms.get(roomId);
    if (!room) return;

    const peer = room.peers.get(peerId);
    if (peer) {
      console.log(`[ROOM_SERVICE] Peer ${peerId} 자원 완전 삭제 시작 (Room: ${roomId})`);

      // 1. Producers 싹 다 지우기
      if (peer.producers) {
        peer.producers.forEach((wrapped: any) => {
          const p = wrapped.producer || wrapped;
          if (p && typeof p.close === 'function' && !p.closed) p.close();
        });
        peer.producers.clear();
      }

      // 2. Consumers 싹 다 지우기
      if (peer.consumers) {
        peer.consumers.forEach((wrapped: any) => {
          const c = wrapped.consumer || wrapped;
          if (c && typeof c.close === 'function' && !c.closed) c.close();
        });
        peer.consumers.clear();
      }

      // 3. Transports 싹 다 지우기 (이게 닫히면 해당 포트가 즉시 반납됨)
      if (peer.transports) {
        peer.transports.forEach((wrapped: any) => {
          const t = wrapped.transport || wrapped;
          if (t && typeof t.close === 'function' && !t.closed) t.close();
        });
        peer.transports.clear();
      }

      // 4. DataProducers / DataConsumers 정리
      if (peer.dataProducers) {
        peer.dataProducers.forEach((wrapped: any) => (wrapped.dataProducer || wrapped).close());
        peer.dataProducers.clear();
      }
      if (peer.dataConsumers) {
        peer.dataConsumers.forEach((wrapped: any) => (wrapped.dataConsumer || wrapped).close());
        peer.dataConsumers.clear();
      }

      console.log(`[ROOM_SERVICE] Peer ${peerId} 의 모든 MediaSoup 리소스가 엔진에서 삭제되었습니다.`);
    }

    // 마지막에 명부에서 삭제
    room.peers.delete(peerId);
  }


  // 🆕 추가: socketId로 모든 방에서 해당 peer 제거
  public removeSocketFromAllRooms(socketId: string): string[] {
    const removedFromRooms: string[] = [];
    
    console.log(`[ROOM_SERVICE] Removing socket ${socketId} from all rooms...`);
    
    // 모든 방을 순회하며 해당 socketId(peerId)가 있는 방 찾기
    for (const [roomId, room] of this.rooms.entries()) {
      if (room.peers.has(socketId)) {
        console.log(`[ROOM_SERVICE] Found socket ${socketId} in room ${roomId}, removing...`);
        this.removePeerFromRoom(roomId, socketId);
        removedFromRooms.push(roomId);
      }
    }
    
    console.log(`[ROOM_SERVICE] Socket ${socketId} removed from ${removedFromRooms.length} rooms: [${removedFromRooms.join(', ')}]`);
    return removedFromRooms;
  }


  
  // SignalingGateway의 handleDisconnect에서 사용할 수 있도록 peerId로 Room을 찾는 헬퍼 메서드 추가
  public getRoomByPeerId(peerId: string): IRoom | undefined {
    for (const room of this.rooms.values()) {
      if (room.peers.has(peerId)) {
        return room;
      }
    }
    return undefined;
  }
}