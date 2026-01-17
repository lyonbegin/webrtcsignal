// src/mediasoup/transport/transport.service.ts
import { Injectable } from '@nestjs/common';
import { RoomService } from '../room/room.service'; // RoomService 경로 확인
import { ITransportOptions } from './transport.interface'; // ITransportOptions 경로 확인
import { WebRtcTransport } from 'mediasoup/node/lib/types';
import { webRtcTransport_options } from '../media.config'; // media.config 경로 확인
import { Socket } from 'socket.io'; // Socket 타입 import 추가

@Injectable()
export class TransportService {
  constructor(private readonly roomService: RoomService) {}

  public async createWebRtcTransport(
    roomId: string,
    peerId: string,
    direction: 'send' | 'recv',
    client: Socket, // <-- 추가: client Socket 인자를 받도록 시그니처 변경
  ): Promise<ITransportOptions> {
    const room = this.roomService.getRoom(roomId);
    if (!room) {
      throw new Error(`Room ${roomId} not found`);
    }

    const transport: WebRtcTransport =
      await room.router.router.createWebRtcTransport({
        ...webRtcTransport_options,
        enableSctp: true,
        numSctpStreams: { OS: 1024, MIS: 1024 },
        appData: {
          peerId,
          clientDirection: direction,
        },
      });

    // --- 수정: roomService.addPeerToRoom 호출 시 client 인자 전달 ---
    // 이 호출은 Peer 객체가 Room에 추가되지 않았을 경우에만 유효합니다.
    // SignalingGateway의 handleJoinChannel에서 이미 addPeerToRoom을 호출하므로,
    // 이 부분은 TransportService의 책임이 아니라면 제거하거나,
    // Peer가 이미 존재하는 경우 Peer 객체를 업데이트하는 로직으로 변경해야 합니다.
    // 현재 구조에서는 handleJoinChannel에서 Peer를 추가하고, TransportService는 Transport만 생성/저장하는 것이 더 깔끔합니다.
    // **여기서는 오류 해결을 위해 client 인자만 추가하고, 구조 변경은 SignalingGateway에서 처리한다고 가정합니다.**
    this.roomService.addPeerToRoom(roomId, peerId, client); 
    // --- 수정 끝 ---

    const peer = room.peers.get(peerId)!; // Peer는 이미 roomService.addPeerToRoom에서 추가되었다고 가정
    peer.transports.set(transport.id, { transport, type: direction });

    const options: ITransportOptions = {
      id: transport.id,
      iceParameters: transport.iceParameters,
      iceCandidates: transport.iceCandidates,
      dtlsParameters: transport.dtlsParameters,
      sctpParameters: transport.sctpParameters, // SCTP 파라미터도 클라이언트에 전달
    };
    
    // console.log(`Created WebRtcTransport ( id: ${transport.id}). Options for client:`, options);
    return options;
  }
}