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

  // public async createWebRtcTransport(
  //   roomId: string,
  //   peerId: string,
  //   direction: 'send' | 'recv',
  //   client: Socket, // <-- 추가: client Socket 인자를 받도록 시그니처 변경
  // ): Promise<ITransportOptions> {
  //   const room = this.roomService.getRoom(roomId);
  //   if (!room) {
  //     throw new Error(`Room ${roomId} not found`);
  //   }

  //   const transport: WebRtcTransport =
  //     await room.router.router.createWebRtcTransport({
  //       ...webRtcTransport_options,
  //       enableSctp: true,
  //       numSctpStreams: { OS: 1024, MIS: 1024 },
  //       appData: {
  //         peerId,
  //         clientDirection: direction,
  //       },
  //     });

  //   // --- 수정: roomService.addPeerToRoom 호출 시 client 인자 전달 ---
  //   // 이 호출은 Peer 객체가 Room에 추가되지 않았을 경우에만 유효합니다.
  //   // SignalingGateway의 handleJoinChannel에서 이미 addPeerToRoom을 호출하므로,
  //   // 이 부분은 TransportService의 책임이 아니라면 제거하거나,
  //   // Peer가 이미 존재하는 경우 Peer 객체를 업데이트하는 로직으로 변경해야 합니다.
  //   // 현재 구조에서는 handleJoinChannel에서 Peer를 추가하고, TransportService는 Transport만 생성/저장하는 것이 더 깔끔합니다.
  //   // **여기서는 오류 해결을 위해 client 인자만 추가하고, 구조 변경은 SignalingGateway에서 처리한다고 가정합니다.**
  //   this.roomService.addPeerToRoom(roomId, peerId, client); 
  //   // --- 수정 끝 ---

  //   const peer = room.peers.get(peerId)!; // Peer는 이미 roomService.addPeerToRoom에서 추가되었다고 가정
  //   peer.transports.set(transport.id, { transport, type: direction });

  //   const options: ITransportOptions = {
  //     id: transport.id,
  //     iceParameters: transport.iceParameters,
  //     iceCandidates: transport.iceCandidates,
  //     dtlsParameters: transport.dtlsParameters,
  //     sctpParameters: transport.sctpParameters, // SCTP 파라미터도 클라이언트에 전달
  //   };
    
  //   // console.log(`Created WebRtcTransport ( id: ${transport.id}). Options for client:`, options);
  //   return options;
  // }
public async createWebRtcTransport(
    roomId: string,
    peerId: string,
    direction: 'send' | 'recv',
    client: Socket, // client Socket 인자 유지
  ): Promise<ITransportOptions> {
    const room = this.roomService.getRoom(roomId);
    if (!room) {
      throw new Error(`Room ${roomId} not found`);
    }

    // ============================================================
    // ✅ [Railway 통합] 환경 감지 및 Transport 옵션 동적 설정 시작
    // ============================================================
    
    // 1. 환경 감지
    const isRailway = !!process.env.RAILWAY_ENVIRONMENT;

    // 2. IP 설정 (Railway는 공인 도메인/IP, 로컬은 127.0.0.1)
    const listenIps = isRailway
      ? [
          {
            ip: '0.0.0.0',
            // Railway 환경변수에서 도메인을 가져와 https:// 제거 후 사용, 없으면 MEDIASOUP_ANNOUNCED_IP 사용
            announcedIp: process.env.RAILWAY_PUBLIC_DOMAIN?.replace(/^https?:\/\//, '') 
               || process.env.MEDIASOUP_ANNOUNCED_IP,
          },
        ]
      : [
          {
            ip: '0.0.0.0',
            announcedIp: '127.0.0.1',
          },
        ];

    // 3. 옵션 병합 (기존 webRtcTransport_options 대신 동적 설정 사용)
    const transportOptions: any = {
      listenIps: listenIps,
      enableUdp: !isRailway,   // 🚂 Railway: UDP 끄기 (TCP 강제)
      enableTcp: true,         // 항상 TCP 켜기
      preferUdp: !isRailway,   // 🚂 Railway: TCP 선호
      initialAvailableOutgoingBitrate: 1000000,
      
      // 기존 코드의 SCTP 및 AppData 설정 유지
      enableSctp: true,
      numSctpStreams: { OS: 1024, MIS: 1024 },
      appData: {
        peerId,
        clientDirection: direction,
      },
    };

    console.log(`🔧 [Transport] Creating ${direction} transport for ${peerId} (Env: ${isRailway ? 'Railway' : 'Local'})`);

    // ============================================================
    // ✅ 설정 끝 -> Transport 생성
    // ============================================================

    const transport: WebRtcTransport =
      await room.router.router.createWebRtcTransport(transportOptions);

    // --- 수정: roomService.addPeerToRoom 호출 시 client 인자 전달 ---
    // (보내주신 주석과 로직 그대로 유지)
    this.roomService.addPeerToRoom(roomId, peerId, client); 
    // --- 수정 끝 ---

    const peer = room.peers.get(peerId)!; 
    peer.transports.set(transport.id, { transport, type: direction });

    const options: ITransportOptions = {
      id: transport.id,
      iceParameters: transport.iceParameters,
      iceCandidates: transport.iceCandidates,
      dtlsParameters: transport.dtlsParameters,
      sctpParameters: transport.sctpParameters, 
    };
    
    // console.log(`Created WebRtcTransport (id: ${transport.id}). Options for client:`, options);
    return options;
  }
}