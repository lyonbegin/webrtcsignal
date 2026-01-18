import {
  ConnectedSocket,
  MessageBody,

  OnGatewayConnection,
  OnGatewayDisconnect,
  OnGatewayInit,
  SubscribeMessage,
  WebSocketGateway,
  WebSocketServer,
} from '@nestjs/websockets';
// import debug from "debug";
import { Server, Socket } from 'socket.io';
import { JoinChannelDto } from './dto/join-channel.dto';
import { RoomService } from 'src/mediasoup/room/room.service';
import { TransportService } from 'src/mediasoup/transport/transport.service';
import { ProducerConsumerService } from 'src/mediasoup/producer-consumer/producer-consumer.service';
import { IClientConsumerData } from 'src/common/interfaces';
import { DataProducer, DataConsumer } from 'mediasoup/node/lib/types';

import { RecoveryService, RoomInfo } from 'src/recovery/recovery.service'; // 👈 추가
import { MediasoupService } from 'src/mediasoup/mediasoup.service';


import { UnifiedSessionService } from 'src/session/unified-session.service'; // 👈 추가

import { redisPublisher } from '../redis/redis.config';
import * as os from 'os';

import { DatabaseSyncService } from '../database/database-sync.service'; 

type UserToFollow = {
  socketId: string;
  username: string;
};
type OnUserFollowedPayload = {
  userToFollow: UserToFollow;
  action: "FOLLOW" | "UNFOLLOW";
};

// const serverDebug = debug("server");
// const ioDebug = debug("io");
// const socketDebug = debug("socket");

// export interface IClientConsumerData {
//   id: string;
//   producerId: string;
//   kind: MediaKind;
//   rtpParameters: RtpParameters;
//   appData?: any;
// }

  @WebSocketGateway({
  transports: ["websocket", "polling"],
    pingTimeout: 3000,    // 3초로 단축
  pingInterval: 5000,   // 5초로 단축  
  cors: {
    origin: ['http://localhost:4321', 'https://localhost:4321','http://localhost:3000', 'https://localhost:3000','http://localhost:3001', 'https://localhost:3001', '*'],
    credentials: true,
  },
})

export class SignalingGateway
  implements OnGatewayInit, OnGatewayConnection, OnGatewayDisconnect
{



  @WebSocketServer()
  server: Server;

  constructor(
    private readonly roomService: RoomService,
    private readonly transportService: TransportService,
    private readonly producerConsumerService: ProducerConsumerService,
    private readonly recoveryService: RecoveryService,
    private readonly mediasoupService: MediasoupService,

    // 🆕 이 두 줄 추가
  private readonly unifiedSessionService: UnifiedSessionService,

  private readonly databaseSyncService: DatabaseSyncService,
  ) {}

  async afterInit(server: Server) {


    console.log('🚀 [Gateway] 서버 초기화 중... DB 데이터와 WebRTC 엔진 동기화 시작');
    await Promise.all([
      this.recoveryService.initializationDone,
      this.mediasoupService.initializationDone, // 👈 여기서 기다림!
    ]);


  this.server = server;


  server.on('connection', (client: Socket) => {
      this.handleConnectTransport(client);
    });
    
    // 🆕 UnifiedSessionService에 server 인스턴스 전달
    this.unifiedSessionService.setServer(server);


    console.log('🚀 [Gateway] DB 데이터 로드 완료 확인. WebRTC 엔진 동기화 시작');

    // 1. RecoveryService는 이미 onModuleInit에서 DB 데이터를 메모리에 올렸음
    // 2. 메모리에 있는 모든 방 정보를 가져옴
    const allRooms = this.recoveryService.getAllRoomsInMemory();
    
    console.log(`📋 [Gateway] 총 ${allRooms.length}개의 방을 WebRTC 엔진에 로드합니다.`);





    // 3. 루프를 돌며 실제 WebRTC Router 생성
    let createdCount = 0;
    for (const room of allRooms) {
      try {
        // Mediasoup RoomService에 방이 없으면 생성
        if (!this.roomService.getRoom(room.roomId)) {
           await this.roomService.createRoom(room.roomId);
           createdCount++;
        }
      } catch (e) {
        console.error(`❌ 방 로드 실패 (${room.roomId}): ${e.message}`);
      }
    }



this.startHealthReporting();
    console.log(`✨ [Gateway] WebRTC 초기화 완료! (${createdCount}개 방 활성화됨)`);
  }




private startHealthReporting() {
  const serverId = process.env.SERVER_ID || 'signal-01';
  const serverUrl = process.env.SERVER_URL || 'http://localhost:5555';
  
  const reportStatus = async () => {
    try {
      // 🆕 객체 배열로 받기
      const rooms = this.recoveryService.getAllPublicRooms();
      const roomIds = rooms.map(r => r.roomId); // ID만 추출 (stats용)
      
      const stats = {
        rooms: rooms.length, 
        users: this.recoveryService.getTotalUserCount(),
        cpu: Math.round(os.loadavg()[0] * 10),
        status: 'healthy',
        timestamp: Date.now(),
        serverUrl: serverUrl,
        roomList: roomIds,
      };
      
      // Redis에 서버 상태 기록
      await redisPublisher.hset(`server:${serverId}`, stats);
      await redisPublisher.expire(`server:${serverId}`, 15);

      // 🆕 각 방마다 서버 매핑 저장 (객체 사용)
      for (const room of rooms) {
        await redisPublisher.set(`room:${room.roomId}:server`, serverId);
        await redisPublisher.set(`room:${room.roomId}:url`, serverUrl);
        await redisPublisher.expire(`room:${room.roomId}:server`, 15);
        await redisPublisher.expire(`room:${room.roomId}:url`, 15);
      }

      // console.log(`💓 [HEALTH_REPORT] ${rooms.length} rooms reported`);
    } catch (error) {
      console.error('❌ [HEALTH] Failed to report:', error);
    }
  };
  
  reportStatus();
  setInterval(reportStatus, 10000);
}


handleConnection(client: Socket) {
  console.log(`[CONNECT] New socket: ${client.id}`);
  
  // 🆕 수정: 즉시 등록 요구 + 타임아웃 설정
  client.emit('connection-established', { 
    socketId: client.id,
    requireRegistration: true 
  });
  
  client.emit('room-list-updated', { rooms: this.roomService.getRoomIds() });

  // // 🆕 추가: 등록 타임아웃 (30초)
  // const registrationTimeout = setTimeout(() => {
  //   if (!this.unifiedSessionService.getUserBySocket(client.id)) {
  //     console.log(`[TIMEOUT] Socket ${client.id} registration timeout`);
  //     client.emit('registration-timeout', { message: 'Registration required within 30 seconds' });
  //     client.disconnect(true);
  //   }
  // }, 30000);

  // client.on('disconnect', () => {
  //   clearTimeout(registrationTimeout);
  // });
}

@SubscribeMessage('register-user')
async handleRegisterUser(
  @MessageBody() data: { userId: string; userInfo: any; forceReconnection?: boolean },
  @ConnectedSocket() client: Socket,
) {
  const { userId, userInfo, forceReconnection } = data;
  
  console.log(`[REGISTER] User ${userId} registering with socket ${client.id}`);




  try {

     if (userInfo && userInfo.nickname) {
      this.recoveryService.addOrUpdateUser(userId, {
        nickname: userInfo.nickname,
        profileColor: userInfo.profileColor || '#000000',
      });
    }
    // 통합 세션 등록 (자동으로 이전 세션 정리 포함)
    const { isReconnection, cleanedResources } = await this.unifiedSessionService.registerOrUpdateSession(
      userId,
      client.id,
      userInfo
    );

    // DB에 세션 등록
    await this.databaseSyncService.registerUserSession(
      userId,
      client.id,
      {
        userAgent: client.request.headers['user-agent'],
        ipAddress: client.request.connection.remoteAddress,
      }
    );

    if (isReconnection) {
      console.log(`[REGISTER] Reconnection processed for ${userId}. Cleaned: ${cleanedResources.length} resources`);
      
      client.emit('reconnection-processed', {
        cleanedResources,
        message: 'Previous session cleaned up successfully'
      });
    }

    const userRooms = this.recoveryService.getUserRooms(userId);
    console.log(`[REGISTER] User ${userId} was in ${userRooms.length} rooms`);

    client.emit('registration-success', {
      userId,
      socketId: client.id,
      isReconnection,
      previousRooms: userRooms,
      cleanedResources: isReconnection ? cleanedResources : [],
    });

    if (userRooms.length > 0 && forceReconnection) {
      client.emit('suggest-room-rejoin', {
        availableRooms: userRooms.map(room => ({
          roomId: room.roomId,
          roomName: room.roomName,
          lastJoined: room.createdAt,
        }))
      });
    }

    return { success: true, isReconnection, socketId: client.id };

  } catch (error) {
    console.error(`[REGISTER_ERROR] Failed to register user ${userId}:`, error);
    
    client.emit('registration-failed', {
      error: error.message,
      userId
    });

    return { success: false, error: error.message };
  }
}




  @SubscribeMessage('init-room-wb') // Excalidraw 클라이언트가 보내는 이벤트 이름과 일치

 async handleinitroomwb( // Mediasoup용 join-room과 구별하기 위해 이름 변경
    @MessageBody() roomID: string, // Excalidraw 룸 ID는 문자열 타입입니다.
    @ConnectedSocket() client: Socket,
  ) {

  client.emit("init-room");////이거 통합시 수정    입장도 안했는데   방먼저 만들고 있음 화이트보드

  }
// 🚀 [추가됨] 클라이언트가 objectId로 방 목록 요청 시 처리
  @SubscribeMessage('get-rooms-by-object')
  handleGetRoomsByObject(
    @MessageBody() data: { objectId: string },
    @ConnectedSocket() client: Socket
  ) {
    const { objectId } = data;
    console.log(`📥 [Gateway] Client ${client.id} requested rooms for object: ${objectId}`);

    const rooms = this.recoveryService.getRoomsByObjectId(objectId);

    return {
      success: true,
      rooms: rooms
    };
  }



async handleDisconnect(client: Socket) {
    console.log(`Client disconnected: ${client.id}`);


    //  // 🆕 추가: 통합 세션 서비스를 통한 정리 (기존 코드 실행 전)
    try {
      const userSession = this.unifiedSessionService.getUserBySocket(client.id);
      if (userSession) {
        console.log(`[UNIFIED_DISCONNECT] Cleaning up session for user ${userSession.userId}`);



          const { userId } = userSession;
    


          
    // 🆕 추가: 모든 방에서 유저 제거
  let room = this.roomService.getRoomByPeerId(client.id);
      try {


        const roomId = room.id;
        await redisPublisher.srem(`room:${room.id}:users`, userId);
        
        // 퇴장 이벤트 발행
        await redisPublisher.publish(
          `presence:room:${roomId}`,
          JSON.stringify({
            type: 'user_left',
            roomId,
            userId,
            timestamp: Date.now(),
          })
        );
        


        console.log(`📝 [REDIS] User ${userId} removed from room:${roomId}:users`);
      } catch (error) {
        console.error('❌ [REDIS] Failed to remove user:', error);
      }
   




        await this.unifiedSessionService.disconnectUser(client.id);
        
        // DB 동기화
        await this.databaseSyncService.disconnectUser(
          userSession.userId, 
          client.id, 
          'socket_disconnect'
        );
      }
    } catch (error) {
      console.error(`[UNIFIED_DISCONNECT_ERROR] Error in unified cleanup:`, error);
    }


  



    const roomsToUpdate: Set<string> = new Set(); 

    const roomsClientWasIn = Array.from(client.rooms);

    for (const roomId of roomsClientWasIn) {
      if (roomId === client.id) continue;

      const room = this.roomService.getRoom(roomId);
      if (room) {
        const peer = room.peers.get(client.id);
        if (peer) {
          console.log(`[SERVER_DISCONNECT] Cleaning up for peer ${client.id} in room ${roomId}.`);






          // Producers 정리
          for (const wrappedProducer of peer.producers.values()) {
            try { 
              wrappedProducer.producer.close(); 
              console.log(`[SERVER_DISCONNECT] Closed producer ${wrappedProducer.producer.id} for peer ${client.id}.`);
              client.to(roomId).emit('producer-closed', { producerId: wrappedProducer.producer.id, peerId: client.id });
            } catch (e) { console.error(`[SERVER_DISCONNECT_ERROR] Error closing producer ${wrappedProducer.producer.id} on disconnect: ${e.message}`); }
          }
          peer.producers.clear();

          // Consumers 정리
          for (const wrappedConsumer of peer.consumers.values()) {
            try { 
              // Assuming IConsumer wraps the actual mediasoup Consumer
              wrappedConsumer.consumer.close(); 
              console.log(`[SERVER_DISCONNECT] Closed consumer ${wrappedConsumer.consumer.id} for peer ${client.id}.`);
            } catch (e) { console.error(`[SERVER_DISCONNECT_ERROR] Error closing consumer on disconnect: ${e.message}`); }
          }
          peer.consumers.clear();

          // DataProducers 정리
          if (peer.dataProducers) {
            for (const wrappedDataProducer of peer.dataProducers.values()) {
              try { 
                wrappedDataProducer.dataProducer.close(); 
                console.log(`[SERVER_DISCONNECT] Closed DataProducer ${wrappedDataProducer.dataProducer.id} for peer ${client.id}.`);
                client.to(roomId).emit('data-producer-closed', { dataProducerId: wrappedDataProducer.dataProducer.id, peerId: client.id });
              } catch (e) { console.error(`[SERVER_DISCONNECT_ERROR] Error closing DataProducer on disconnect: ${e.message}`); }
            }
            peer.dataProducers.clear();
          }

          // DataConsumers 정리
          if (peer.dataConsumers) {
            for (const wrappedDataConsumer of peer.dataConsumers.values()) {
              try { 
                wrappedDataConsumer.dataConsumer.close(); 
                console.log(`[SERVER_DISCONNECT] Closed DataConsumer ${wrappedDataConsumer.dataConsumer.id} for peer ${client.id}.`);
              } catch (e) { console.error(`[SERVER_DISCONNECT_ERROR] Error closing DataConsumer on disconnect: ${e.message}`); }
            }
            peer.dataConsumers.clear();
          }

          // Transports 정리
          for (const wrappedTransport of peer.transports.values()) {
            try { 
              wrappedTransport.transport.close(); 
              console.log(`[SERVER_DISCONNECT] Closed transport ${wrappedTransport.transport.id} for peer ${client.id}.`);
            } catch (e) { console.error(`[SERVER_DISCONNECT_ERROR] Error closing transport on disconnect: ${e.message}`); }
          }
          peer.transports.clear();

          this.roomService.removePeerFromRoom(roomId, client.id);
          console.log(`Peer ${client.id} removed from room ${roomId}.`);
          
          client.leave(roomId);
          client.to(roomId).emit('peer-left', { peerId: client.id });

          if (room.peers.size === 0) {
            room.router.router.close(); // Room.router.router로 접근
            this.roomService.removeRoom(roomId);
            console.log(`Room ${roomId} removed as all peers left.`);
            roomsToUpdate.add(roomId);
          }
        }
      }
    }


console.log(`[Excalidraw Socket] ${client.id} has disconnected`);

    // 클라이언트가 속한 모든 룸을 순회합니다.
    // 이는 Excalidraw 관련 룸(일반 협업 룸 및 팔로우 룸)을 정리하기 위함입니다.
    for (const roomID of Array.from(client.rooms)) {
        // 자신의 소켓 ID로 된 룸은 건너뜁니다 (이 룸은 클라이언트 자신만을 위한 것이므로).
        if (roomID === client.id) continue;

        // 해당 룸에 남아있는 다른 클라이언트들을 가져옵니다 (현재 연결 해제 중인 클라이언트 제외).
        const otherClients = (await this.server.in(roomID).fetchSockets()).filter(
            (_socket) => _socket.id !== client.id,
        );

        // 룸 이름이 'follow@'로 시작하는지 확인하여 팔로우 룸인지 식별합니다.
        const isFollowRoom = roomID.startsWith("follow@");

        // --- Excalidraw: 일반 협업 룸 정리 로직 ---
        // 팔로우 룸이 아니고, 룸에 다른 클라이언트가 남아있는 경우
        if (!isFollowRoom && otherClients.length > 0) {
            // 자신을 제외한 룸의 다른 모든 클라이언트에게 'room-user-change' 이벤트를 브로드캐스트하여
            // 사용자 목록이 변경되었음을 알립니다.
            client.broadcast.to(roomID).emit(
                "room-user-change",
                otherClients.map((s) => s.id), // 남아있는 클라이언트들의 소켓 ID 목록
            );
        }

        // --- Excalidraw: 팔로우 룸 정리 로직 ---
        // 팔로우 룸이고, 룸에 아무도 남아있지 않은 경우 (즉, 마지막 팔로워가 떠난 경우)
        if (isFollowRoom && otherClients.length === 0) {
            // 팔로우 당하던 사용자의 소켓 ID를 추출합니다.
            const followedSocketId = roomID.replace("follow@", "");
            // 팔로우 당하던 사용자에게 'broadcast-unfollow' 이벤트를 보내 팔로우 관계가 종료되었음을 알립니다.
            this.server.to(followedSocketId).emit("broadcast-unfollow");
        }
        // Mediasoup 관련 정리 로직은 여기에 포함되지 않습니다.
    }





    if (roomsToUpdate.size > 0 || roomsClientWasIn.length > 1) {
      this.server.emit('room-list-updated', { rooms: this.roomService.getRoomIds() });
    }


// 🆕 추가: 최종 정리 확인 로그
    console.log(`[DISCONNECT_COMPLETE] All cleanup completed for socket ${client.id}`);

  }

 /**
   * @SubscribeMessage('join-room')
   * Excalidraw 클라이언트가 특정 협업 방에 참여할 때 호출되는 핸들러입니다.
   * 이 메서드는 공식 Excalidraw 서버의 'join-room' 로직을 NestJS로 통합합니다.
   * @param roomID 클라이언트가 참여하려는 Excalidraw 방의 문자열 ID입니다.
   * @param client 이벤트를 보낸 클라이언트의 Socket 인스턴스입니다.
   */
  @SubscribeMessage('join-room') // Excalidraw 클라이언트가 보내는 이벤트 이름과 일치

 async handleExcalidrawJoinRoom( // Mediasoup용 join-room과 구별하기 위해 이름 변경
    @MessageBody() roomID: string, // Excalidraw 룸 ID는 문자열 타입입니다.
    @ConnectedSocket() client: Socket,
  ) {

  // async handleExcalidrawJoinRoom( // Mediasoup용 join-room과 구별하기 위해 이름 변경
  //   roomID: string, // Excalidraw 룸 ID는 문자열 타입입니다.
  //   client: Socket,
  // ) {


    
    // 디버그 로그: 클라이언트가 어떤 Excalidraw 방에 조인하는지 기록합니다.
    console.log(`[Excalidraw Socket] ${client.id} has joined Excalidraw room ${roomID}`);

    // 클라이언트를 해당 Socket.IO 룸에 조인시킵니다.
    // 이는 이 클라이언트가 해당 룸으로 브로드캐스트되는 메시지를 수신할 수 있게 합니다.
    await client.join(roomID);

    // 해당 룸에 현재 연결된 모든 소켓(클라이언트) 목록을 가져옵니다.
    const socketsInRoom = await this.server.in(roomID).fetchSockets();

    // 룸에 참여한 클라이언트 수를 확인하여 'first-in-room' 또는 'new-user' 이벤트를 보냅니다.
    if (socketsInRoom.length <= 1) {
      // 현재 클라이언트가 해당 방의 첫 번째 사용자이거나 유일한 사용자입니다.
      // 자신에게만 'first-in-room' 이벤트를 보냅니다.
      client.emit("first-in-room");
      console.log(`[Excalidraw Socket] ${client.id} is first in Excalidraw room ${roomID}`);
    } else {
      // 방에 이미 다른 사용자가 있습니다.
      // 자신을 제외한 해당 룸의 모든 다른 클라이언트에게 'new-user' 이벤트를 브로드캐스트합니다.
      // 새로 조인한 클라이언트의 ID를 함께 보냅니다.
      console.log(`[Excalidraw Socket] ${client.id} new-user emitted to Excalidraw room ${roomID}`);
      client.broadcast.to(roomID).emit("new-user", client.id);
    }

    // 해당 룸에 있는 모든 클라이언트에게 업데이트된 사용자 목록을 'room-user-change' 이벤트로 보냅니다.
    // 이는 Excalidraw UI에서 참여자 목록을 업데이트하는 데 사용될 수 있습니다.
    this.server.in(roomID).emit(
      "room-user-change",
      socketsInRoom.map((socket) => socket.id), // 소켓 ID 배열
    );
  }

  /**
   * @SubscribeMessage('server-broadcast')
   * Excalidraw 드로잉 데이터의 일반적인 업데이트를 처리합니다.
   * 클라이언트가 보낸 데이터를 자신을 제외한 룸의 다른 모든 클라이언트에게 중계합니다.
   * 원본 Socket.IO 코드 근거: socket.on("server-broadcast", ...)
   * @param data [roomID, encryptedData, iv] 형식의 배열입니다.
   * @param client 이벤트를 보낸 클라이언트의 Socket 인스턴스입니다.
   */
  @SubscribeMessage('server-broadcast')
  handleExcalidrawServerBroadcast(
    @MessageBody() data: [string, ArrayBuffer, Uint8Array], // Excalidraw 데이터 타입에 맞게 정의
    @ConnectedSocket() client: Socket,
  ) {
    const [roomID, encryptedData, iv] = data;
    console.log(`[Excalidraw Socket] ${client.id} sends update to Excalidraw room ${roomID}`);
    // 자신을 제외한 해당 룸의 모든 클라이언트에게 'client-broadcast' 이벤트를 중계합니다.
    client.broadcast.to(roomID).emit("client-broadcast", encryptedData, iv);
  }

  /**
   * @SubscribeMessage('server-volatile-broadcast')
   * Excalidraw 드로잉 데이터 중 휘발성 업데이트(예: 마우스 포인터 위치)를 처리합니다.
   * 이 업데이트는 신뢰성이 낮아도 되며 빠르게 전송됩니다.
   * 원본 Socket.IO 코드 근거: socket.on("server-volatile-broadcast", ...)
   * @param data [roomID, encryptedData, iv] 형식의 배열입니다.
   * @param client 이벤트를 보낸 클라이언트의 Socket 인스턴스입니다.
   */
  @SubscribeMessage('server-volatile-broadcast')
  handleExcalidrawServerVolatileBroadcast(
    @MessageBody() data: [string, ArrayBuffer, Uint8Array], // Excalidraw 데이터 타입에 맞게 정의
    @ConnectedSocket() client: Socket,
  ) {
    const [roomID, encryptedData, iv] = data;
    console.log(`[Excalidraw Socket] ${client.id} sends volatile update to Excalidraw room ${roomID}`);
    // 자신을 제외한 해당 룸의 모든 클라이언트에게 'client-broadcast' 이벤트를 휘발성으로 중계합니다.
    client.volatile.broadcast
      .to(roomID)
      .emit("client-broadcast", encryptedData, iv);
  }


@SubscribeMessage('get-my-rooms')
handleGetMyRooms(
    @ConnectedSocket() client: Socket,
    @MessageBody() data: { peerId: string },
): any {
    const peerId = data.peerId || client.id;
    console.log(`[GET_MY_ROOMS] Request from peerId: ${peerId}`);
    
    const myRooms = [];
    
    // 모든 방을 순회하며 내가 참여한 방 찾기
    for (const roomId of this.roomService.getRoomIds()) {
        const room = this.roomService.getRoom(roomId);
        if (room && room.peers.has(peerId)) {
            myRooms.push({
                roomId: room.id,
                peerCount: room.peers.size,
            });
        }
    }
    
    console.log(`[GET_MY_ROOMS] Found ${myRooms.length} rooms for peer ${peerId}:`, myRooms);
    
    return { success: true, rooms: myRooms };
}
  /**
   * @SubscribeMessage('user-follow')
   * Excalidraw에서 사용자가 다른 사용자를 팔로우하거나 언팔로우할 때 호출됩니다.
   * 팔로우 상태에 따라 특정 'follow' 룸에 조인하거나 떠납니다.
   * 원본 Socket.IO 코드 근거: socket.on("user-follow", ...)
   * @param payload 팔로우/언팔로우 액션 및 대상 사용자 정보를 포함하는 객체입니다.
   * @param client 이벤트를 보낸 클라이언트의 Socket 인스턴스입니다.
   */
  @SubscribeMessage('user-follow')
  async handleExcalidrawUserFollow(
    @MessageBody() payload: OnUserFollowedPayload, // 정의된 OnUserFollowedPayload 타입 사용
    @ConnectedSocket() client: Socket,
  ) {
    // 팔로우 전용 룸 ID를 생성합니다. (예: "follow@<팔로우 당하는 사용자 Socket ID>")
    const roomID = `follow@${payload.userToFollow.socketId}`;

    switch (payload.action) {
      case "FOLLOW": {
        await client.join(roomID); // 팔로우 룸에 클라이언트를 조인시킵니다.
        // 팔로우 룸에 현재 있는 모든 소켓(클라이언트, 즉 팔로워) 목록을 가져옵니다.
        const socketsInFollowRoom = await this.server.in(roomID).fetchSockets();
        const followedBy = socketsInFollowRoom.map((socket) => socket.id);

        // 팔로우 당하는 사용자에게 'user-follow-room-change' 이벤트를 보내 팔로워 목록을 알립니다.
        this.server.to(payload.userToFollow.socketId).emit(
          "user-follow-room-change",
          followedBy,
        );
        console.log(`[Excalidraw Socket] Client ${client.id} started following ${payload.userToFollow.socketId}`);
        break;
      }
      case "UNFOLLOW": {
        await client.leave(roomID); // 팔로우 룸에서 클라이언트를 떠나게 합니다.
        // 팔로우 룸에 남아있는 소켓(클라이언트) 목록을 다시 가져옵니다.
        const socketsInFollowRoom = await this.server.in(roomID).fetchSockets();
        const followedBy = socketsInFollowRoom.map((socket) => socket.id);

        // 팔로우 당하는 사용자에게 'user-follow-room-change' 이벤트를 보내 팔로워 목록을 알립니다.
        this.server.to(payload.userToFollow.socketId).emit(
          "user-follow-room-change",
          followedBy,
        );
        console.log(`[Excalidraw Socket] Client ${client.id} unfollowed ${payload.userToFollow.socketId}`);
        break;
      }
    }
  }


  
  @SubscribeMessage('get-rooms')
  handleGetRooms(): string[] {
    const rooms = this.roomService.getRoomIds();
    console.log(`Sending available rooms: ${rooms.join(', ')}`);
    return rooms;
  }




@SubscribeMessage('create-data-producer')
async handleCreateDataProducer(
    @ConnectedSocket() client: Socket,
    @MessageBody()
    { transportId, roomId, peerId, sctpStreamParameters, label, protocol, appData }: {
        transportId: string;
        roomId: string;
        peerId: string;
        sctpStreamParameters: any;
        label: string;
        protocol: string;
        appData?: any;
    },
): Promise<any> {
    console.log(`[SERVER_DATAPRODUCER] Received 'create-data-producer' request from peer ${peerId} in room ${roomId}.`);
    console.log(`[SERVER_DATAPRODUCER] transportId: ${transportId}, label: ${label}, protocol: ${protocol}`);
    console.log(`[SERVER_DATAPRODUCER] SCTP Stream Parameters: ${JSON.stringify(sctpStreamParameters)}, AppData: ${JSON.stringify(appData)}`);

    try {
        const room = this.roomService.getRoom(roomId);
        if (!room) {
            console.error(`[SERVER_DATAPRODUCER_ERROR] Room ${roomId} not found.`);
            return { error: `Room ${roomId} not found` };
        }
        
        const peer = room.peers.get(peerId);
        if (!peer) {
            console.error(`[SERVER_DATAPRODUCER_ERROR] Peer ${peerId} not found in room ${roomId}.`);
            return { error: `Peer ${peerId} not found` };
        }

        const wrappedTransport = peer.transports.get(transportId);
        if (!wrappedTransport || !wrappedTransport.transport) { 
            console.error(`[SERVER_DATAPRODUCER_ERROR] Send Transport ${transportId} not found or not initialized for peer ${peerId}.`);
            return { error: `Send Transport ${transportId} not found for peer ${peerId}` };
        }
        const transport = wrappedTransport.transport;

        // 🆕 클라이언트에서 보낸 appData와 Peer의 userInfo 병합
        const finalAppData = {
            ...(peer.userInfo || {}),  // Peer의 userInfo
            ...(appData || {}),        // 클라이언트가 보낸 appData (우선순위 높음)
        };

        const dataProducer = await transport.produceData({
            sctpStreamParameters,
            label,
            protocol,
            appData: finalAppData,  // 🆕 병합된 appData 사용
        });

        console.log(`[SERVER_DATAPRODUCER] DataProducer created successfully for peer ${peerId}:`);
        console.log(`[SERVER_DATAPRODUCER]   ID: ${dataProducer.id}`);
        console.log(`[SERVER_DATAPRODUCER]   Label: ${dataProducer.label}`);
        console.log(`[SERVER_DATAPRODUCER]   Protocol: ${dataProducer.protocol}`);
        console.log(`[SERVER_DATAPRODUCER]   AppData:`, finalAppData);  // 🆕 로그

        if (!peer.dataProducers) {
            peer.dataProducers = new Map();
        }
        peer.dataProducers.set(dataProducer.id, { dataProducer: dataProducer });

        dataProducer.on('transportclose', () => {
            console.log(`[SERVER_DATAPRODUCER_EVENT] DataProducer ${dataProducer.id} transport closed.`);
            if (peer.dataProducers) peer.dataProducers.delete(dataProducer.id);
        });
        
        dataProducer.on('@close', () => { 
            console.log(`[SERVER_DATAPRODUCER_EVENT] DataProducer ${dataProducer.id} closed.`);
            if (peer.dataProducers) peer.dataProducers.delete(dataProducer.id);
            for (const otherPeer of room.peers.values()) {
                if (otherPeer.id !== peer.id) {
                    otherPeer.clientSocket.emit('data-producer-closed', { 
                        dataProducerId: dataProducer.id, 
                        peerId: peer.id, 
                        roomId: roomId 
                    });
                }
            }
        });

        for (const otherPeer of room.peers.values()) {
            if (otherPeer.id !== peer.id) {
                // console.log(`[SERVER_DATAPRODUCER] roomId ${roomId} Notifying peer ${otherPeer.id} about new data producer from ${peer.id}.`);

                otherPeer.clientSocket.emit('new-data-producer', {
                    dataProducerId: dataProducer.id,
                    peerId: peer.id,
                    label: dataProducer.label,
                    protocol: dataProducer.protocol,
                    sctpStreamParameters: dataProducer.sctpStreamParameters,
                    roomId: roomId,
                    appData: dataProducer.appData,  // 🆕 병합된 appData 전달
                });
            }
        }

        // console.log(`[SERVER_DATAPRODUCER] Sending response to client ${peerId}: { dataProducerId: ${dataProducer.id} }`);
        return { dataProducerId: dataProducer.id };

    } catch (error) {
        console.error(`[SERVER_DATAPRODUCER_ERROR] Error in handleCreateDataProducer for peer ${peerId}: ${error.message}`);
        console.error(`[SERVER_DATAPRODUCER_ERROR] Stack: ${error.stack}`);
        return { error: `Failed to create data producer: ${error.message}` };
    }
}

@SubscribeMessage('direct-message')
async handleDirectMessage(
    @ConnectedSocket() client: Socket,
    @MessageBody() data: { targetId: string; message: any; mode: boolean }
) {
    const { targetId, message, mode } = data;

    const payload = {
        ...message,
        senderId: client.id,
        timestamp: new Date().toISOString(),
    };

    // 귓속말 (mode === true)
    if (mode) {
        console.log(`💌 [PRIVATE] From: ${client.id} >> To: ${targetId}`);
        
        // 특정 유저에게만 전송
        this.server.to(targetId).emit('new-direct-message', payload);
        
        // 🆕 Redis Pub
        await redisPublisher.publish(
            `private:${targetId}`,
            JSON.stringify({
                type: 'private_message',
                targetUserId: targetId,
                ...message,
                timestamp: Date.now(),
            })
        );
        
    } 
    // 일반 채팅 (mode === false)
    else {
        console.log(`📢 [PUBLIC] From: ${client.id}`);
        
        // 🆕 Redis Pub
        await redisPublisher.publish(
            `chat:room:${message.roomId || 'unknown'}`,
            JSON.stringify({
                type: 'chat',
                ...message,
                timestamp: Date.now(),
            })
        );
        
   
    }
}


  // === 새로운 create-data-producer 핸들러 메서드 추가 끝 ===
// === 새로운 consume-data-producer 핸들러 추가 시작 ===
@SubscribeMessage('consume-data-producer')
  async handleConsumeDataProducer(
      @ConnectedSocket() client: Socket,
      @MessageBody() { roomId, peerId, transportId, dataProducerId }: {
          roomId: string;
          peerId: string;
          transportId: string;
          dataProducerId: string;
      }
  ): Promise<any> {
      console.log(`[SERVER_DATACONSUMER] Received 'consume-data-producer' request from peer ${peerId} in room ${roomId}.`);
      console.log(`[SERVER_DATACONSUMER] transportId: ${transportId}, dataProducerId: ${dataProducerId}`);

      try {
          const room = this.roomService.getRoom(roomId);
          if (!room) {
              console.error(`[SERVER_DATACONSUMER_ERROR] Room ${roomId} not found.`);
              return { error: `Room ${roomId} not found` };
          }
          const consumerPeer = room.peers.get(peerId);
          if (!consumerPeer) {
              console.error(`[SERVER_DATACONSUMER_ERROR] Consumer peer ${peerId} not found in room ${roomId}.`);
              return { error: `Consumer peer ${peerId} not found` };
          }


          const userSession = this.unifiedSessionService.getUserBySocket(client.id);
if (!userSession) {
  return { error: 'User session not found' };
}



          const wrappedRecvTransport = consumerPeer.transports.get(transportId);
          if (!wrappedRecvTransport || !wrappedRecvTransport.transport) { 
              console.error(`[SERVER_DATACONSUMER_ERROR] Recv Transport ${transportId} not found or not initialized for peer ${peerId}.`);
              return { error: `Recv Transport ${transportId} not found for peer ${peerId}` };
          }
          const recvTransport = wrappedRecvTransport.transport;

          let producerPeerId = null;
          let targetDataProducerInstance: DataProducer | undefined = undefined; 
          for (const [pId, p] of room.peers.entries()) {
              if (p.dataProducers) { 
                  const wrappedDataProducer = p.dataProducers.get(dataProducerId);
                  if (wrappedDataProducer && wrappedDataProducer.dataProducer) {
                      targetDataProducerInstance = wrappedDataProducer.dataProducer;
                      producerPeerId = p.id;
                      break;
                  }
              }
          }

          if (!targetDataProducerInstance) {
              console.error(`[SERVER_DATACONSUMER_ERROR] DataProducer ${dataProducerId} not found in room ${roomId}.`);
              return { error: `DataProducer ${dataProducerId} not found` };
          }

          // DataConsumerOptions에는 sctpStreamParameters, label, protocol, appData가 직접 포함되지 않습니다.
          // Mediasoup v3 docs (DataConsumerOptions)에 따르면 { dataProducerId: string, id?: string, appData?: AppData } 입니다.
          // label, protocol, sctpStreamParameters는 DataConsumer가 DataProducer로부터 상속받습니다.
          const dataConsumer = await recvTransport.consumeData({
              dataProducerId: targetDataProducerInstance.id,
              // sctpStreamParameters, label, protocol은 consumeData 옵션이 아니라 DataConsumer 객체의 속성으로 접근
              appData: targetDataProducerInstance.appData, // appData는 전달될 수 있음
          });

          console.log(`[SERVER_DATACONSUMER] DataConsumer created for peer ${peerId}:`);
          console.log(`[SERVER_DATACONSUMER]   ID: ${dataConsumer.id}`);
          console.log(`[SERVER_DATACONSUMER]   DataProducerID: ${dataConsumer.dataProducerId}`);


          this.unifiedSessionService.trackMediaSoupResource(
  userSession.userId, roomId, 'dataProducer', dataConsumer.dataProducerId
);



          if (!consumerPeer.dataConsumers) {
            consumerPeer.dataConsumers = new Map();
          }
          consumerPeer.dataConsumers.set(dataConsumer.id, { dataConsumer: dataConsumer }); 

          dataConsumer.on('transportclose', () => {
              console.log(`[SERVER_DATACONSUMER_EVENT] DataConsumer ${dataConsumer.id} transport closed.`);
              if (consumerPeer.dataConsumers) consumerPeer.dataConsumers.delete(dataConsumer.id);
          });
          // Mediasoup v3 API changes: 'producerclose' event for DataConsumer is 'dataproducerclose'
          dataConsumer.on('dataproducerclose', () => { 
              console.log(`[SERVER_DATACONSUMER_EVENT] DataConsumer ${dataConsumer.id} producer closed.`);
              if (consumerPeer.dataConsumers) consumerPeer.dataConsumers.delete(dataConsumer.id);
          });
          // Mediasoup v3 API changes: 'close' event for DataConsumer is '@close'
          dataConsumer.on('@close', () => { 
              console.log(`[SERVER_DATACONSUMER_EVENT] DataConsumer ${dataConsumer.id} closed.`);
              if (consumerPeer.dataConsumers) consumerPeer.dataConsumers.delete(dataConsumer.id);
          });

          const dataConsumerInfo = {
              id: dataConsumer.id,
              dataProducerId: dataConsumer.dataProducerId,
              // sctpStreamParameters, label, protocol은 DataConsumer 객체 자체에서 조회
              sctpStreamParameters: dataConsumer.sctpStreamParameters, 
              label: dataConsumer.label,
              protocol: dataConsumer.protocol,
              appData: dataConsumer.appData,
          };
          console.log(`[SERVER_DATACONSUMER] Sending dataConsumerInfo to client ${peerId}:`, dataConsumerInfo);
          return { dataConsumerInfo };

      } catch (error) {
          console.error(`[SERVER_DATACONSUMER_ERROR] Error in handleConsumeDataProducer for peer ${peerId}: ${error.message}`);
          console.error(`[SERVER_DATACONSUMER_ERROR] Stack: ${error.stack}`);
          return { error: `Failed to consume data producer: ${error.message}` };
      }
  }
// === 새로운 consume-data-producer 핸들러 추가 끝 ===

  @SubscribeMessage('create-room')
  async handleCreateRoom(@MessageBody() roomId: string, @ConnectedSocket() client: Socket): Promise<{ success: boolean; roomId?: string; error?: string }> {
    if (!roomId || typeof roomId !== 'string' || roomId.trim() === '') {
      console.log(`Client ${client.id} tried to create an empty or invalid room ID.`);
      return { success: false, error: 'Room ID cannot be empty or invalid.' };
    }
    const trimmedRoomId = roomId.trim();

    if (this.roomService.getRoom(trimmedRoomId)) {
      console.log(`Client ${client.id} tried to create existing room '${trimmedRoomId}'.`);
      return { success: false, error: `Room '${trimmedRoomId}' already exists.` };
    }
    try {
      await this.roomService.createRoom(trimmedRoomId);


      // 2. 🔥 [추가] RecoveryService 메모리에 등록 (동기화)
      const newRoomInfo: RoomInfo = {
        roomId: trimmedRoomId,
        objectId: 'temp-object-id', // 실제로는 클라이언트에서 받아야 함
        roomName: trimmedRoomId,
        botType: 'none',
        hostUserId: client.id,
        isPublic: true,
        maxParticipants: 10,
        contentType: 'video',
        thumbnail: '',
        contentTitle: 'New Room',
        keyword: '',
        createdAt: new Date(),
      };
      this.recoveryService.addRoomToMemory(newRoomInfo);



      console.log(`Room '${trimmedRoomId}' created by client ${client.id}`);
      this.server.emit('room-list-updated', { rooms: this.roomService.getRoomIds() });
      return { success: true, roomId: trimmedRoomId };
    } catch (error) {
      console.error(`Error creating room '${trimmedRoomId}':`, error);
      return { success: false, error: error.message };
    }
  }


  
@SubscribeMessage('join-room-rtc')
async handleJoinChannel(
    @MessageBody() dto: JoinChannelDto & { userInfo?: any },  // 🆕 userInfo 타입 추가
    @ConnectedSocket() client: Socket,
) {
    const { roomId, peerId, userInfo } = dto;  // 🆕 userInfo 추출
    console.log(`Client ${client.id} (${peerId}) attempting to join room: ${roomId}`);
    console.log(`[DEBUG] Received userInfo:`, userInfo);  // 🆕 로그


  const userSession = this.unifiedSessionService.getUserBySocket(client.id);
  if (!userSession) {
    console.error(`[JOIN_ERROR] Unregistered socket ${client.id} trying to join room`);
    return { 
      error: 'User not registered. Please register first.',
      requireRegistration: true 
    };
  }

  const userId = userSession.userId;
   console.log(`[JOIN] User ${userId} (${client.id}) joining room: ${roomId}`);





    try {
        let room = this.roomService.getRoom(roomId);

        if (!room) {
            // Mediasoup엔 없지만 DB(Recovery)엔 있는 경우 복구
            const recoveredRoom = this.recoveryService.getRoom(roomId);
            if (recoveredRoom) {
                await this.roomService.createRoom(roomId);
                room = this.roomService.getRoom(roomId);
            } else {
                return { error: `Room ${roomId} does not exist.` };
            }
        }
        
        // 🆕 userInfo와 함께 Peer 추가
        this.roomService.addPeerToRoom(roomId, peerId, client, userInfo);

        // this.recoveryService.addParticipantToRoom(roomId, peerId);

        const currentPeer = room.peers.get(peerId); 
        if (!currentPeer) {
            console.error(`[SERVER_JOINCHANNEL_ERROR] Peer ${peerId} not found in room after addPeerToRoom.`);
            return { error: `Internal server error: Peer not initialized.` };
        }

        const sendTransportOptions = await this.transportService.createWebRtcTransport(
            roomId,
            peerId,
            'send',
            client, 
        );

        const recvTransportOptions = await this.transportService.createWebRtcTransport(
            roomId,
            peerId,
            'recv',
            client, 
        );

        client.join(roomId);

        const currentPeerIds = Array.from(room.peers.keys());

        const existingDataProducers = []; 
        const existingProducers = [];
        
        for (const [otherPeerId, peer] of room.peers.entries()) {
            if (otherPeerId !== peerId) {
                for (const wrappedProducer of peer.producers.values()) {
                    existingProducers.push({
                        producerId: wrappedProducer.producer.id,
                        peerId: otherPeerId,
                        kind: wrappedProducer.producer.kind,
                        roomId: roomId,
                        appData: wrappedProducer.producer.appData,  // appData 이미 포함됨
                    });
                }

                if (peer.dataProducers) {
                    for (const wrappedDataProducer of peer.dataProducers.values()) {
                        const dataProducer = wrappedDataProducer.dataProducer;

                        if (!dataProducer || !dataProducer.id) {
                            console.error(`[SERVER_JOINCHANNEL_ERROR] Found an existing data producer with undefined ID for peer ${otherPeerId}. Skipping.`);
                            continue;
                        }

                        console.log(`[SERVER_JOINCHANNEL_DEBUG] Adding existing data producer to list: ID=${dataProducer.id}, Peer=${otherPeerId}`);

                        existingDataProducers.push({
                            id: dataProducer.id,
                            peerId: otherPeerId,
                            label: dataProducer.label,
                            protocol: dataProducer.protocol,
                            sctpStreamParameters: dataProducer.sctpStreamParameters,
                            roomId: roomId,
                            appData: userInfo,  // appData 이미 포함됨
                        });
                    }
                }
            }
        }

        // console.log(`[SERVER_JOINCHANNEL] Found ${existingDataProducers.length} existing data producers for room ${roomId}.`);

        client.emit('update-peer-list', { peerIds: currentPeerIds });
        client.to(roomId).emit('new-peer', { peerId });
        // console.log(`Client ${client.id} joined room ${roomId}. Peers in room: ${currentPeerIds.length}`);



        await this.unifiedSessionService.joinRoom(userId, roomId, client.id);

    // 🆕 추가: DB에 방 참여 기록
    await this.databaseSyncService.registerRoomSession(userId, roomId, client.id);




        return {
          success: true,                    // 🆕 추가
    // userId: userId,    
            peerId: peerId, 
            sendTransportOptions,
            recvTransportOptions,
            rtpCapabilities: room.router.router.rtpCapabilities,
            sctpCapabilities: room.sctpCapabilities,
            peerIds: currentPeerIds,
            existingProducers,
            existingDataProducers, 
 
        };



    } catch (error) {
        console.error(`join-room error for client ${client.id} in room '${roomId}':`, error);
        client.emit('join-room-error', { error: error.message });
        this.roomService.removePeerFromRoom(roomId, peerId);
    }
}





 @SubscribeMessage('leave-room')
  async handleLeaveRoom(@ConnectedSocket() client: Socket) {
    console.log(`Client ${client.id} attempting to leave room(s).`);
    const roomsClientWasIn = Array.from(client.rooms);
    let roomListChanged = false;

    for (const roomId of roomsClientWasIn) {
      if (roomId !== client.id) {
        const room = this.roomService.getRoom(roomId);
        if (room) {
          const peer = room.peers.get(client.id);
          if (peer) {
            for (const wrappedProducer of peer.producers.values()) {
              try { wrappedProducer.producer.close(); } catch (e) { console.error(`Error closing producer on leave: ${e.message}`); }
            }
            for (const wrappedConsumer of peer.consumers.values()) {
              try { wrappedConsumer.consumer.close(); } catch (e) { console.error(`Error closing consumer on leave: ${e.message}`); }
            }
            for (const wrappedTransport of peer.transports.values()) {
              try { wrappedTransport.transport.close(); } catch (e) { console.error(`Error closing transport on leave: ${e.message}`); }
            }

            // DataProducers 정리 추가
            if (peer.dataProducers) {
              for (const wrappedDataProducer of peer.dataProducers.values()) {
                try { wrappedDataProducer.dataProducer.close(); } catch (e) { console.error(`Error closing DataProducer on leave: ${e.message}`); }
              }
              peer.dataProducers.clear();
            }
            // DataConsumers 정리 추가
            if (peer.dataConsumers) {
              for (const wrappedDataConsumer of peer.dataConsumers.values()) {
                try { wrappedDataConsumer.dataConsumer.close(); } catch (e) { console.error(`Error closing DataConsumer on leave: ${e.message}`); }
              }
              peer.dataConsumers.clear();
            }

            this.roomService.removePeerFromRoom(roomId, client.id);
            
            client.leave(roomId);
            client.to(roomId).emit('peer-left', { peerId: client.id });
            console.log(`Peer ${client.id} left room ${roomId} (explicit leave).`);

            if (room.peers.size === 0) {
              room.router.router.close();
              this.roomService.removeRoom(roomId);
              console.log(`Room ${roomId} removed as all peers left.`);
              roomListChanged = true;
            }
          }
        }
      }
    }

    if (roomListChanged) {
      this.server.emit('room-list-updated', { rooms: this.roomService.getRoomIds() });
    }
    return { left: true };
  }



  // @SubscribeMessage('connect-transport')


  // async handleConnectTransport(
  //   @MessageBody() data,
  //   @ConnectedSocket() client: Socket,
  // ) {
  //   const { roomId, peerId, dtlsParameters, transportId } = data;
  //  console.log(`[DEBUG] connect-transport received for room: '${roomId}', peer: '${peerId}', transportId: '${transportId}'`);

  //   const room = this.roomService.getRoom(roomId);
  //   if (!room) {
  //    console.error(`[DEBUG] connect-transport error: Room '${roomId}' not found.`);
  //     return { error: 'Room not found' };
  //   }
  //   console.log(`[DEBUG] Room '${roomId}' found. Peers in room: ${Array.from(room.peers.keys()).join(', ')}`);

  //   const peer = room.peers.get(peerId);
  //   if (!peer) {
  //     console.error(`[DEBUG] connect-transport error: Peer '${peerId}' not found in room '${roomId}' after room lookup.`);
  //     console.error(`[DEBUG] Available transports for peer '${peerId}':`, Array.from(peer.transports.keys()));
  //     return { error: 'Peer not found' };
  //   }
  //   console.log(`[DEBUG] Peer '${peerId}' found. Transports for this peer: ${Array.from(peer.transports.keys()).join(', ')}`);

  //   const transportData = peer.transports.get(transportId);
  //   if (!transportData) {
  //     console.error(`[DEBUG] connect-transport error: Transport '${transportId}' not found for peer '${peerId}' in room '${roomId}'.`);
  //     console.error(`[DEBUG] Available transports for peer '${peerId}':`, Array.from(peer.transports.keys()));
  //     return { error: 'Transport not found' };
  //   }
  //  console.log(`[DEBUG] Transport '${transportId}' found for peer '${peerId}'.`);

  //   try {
  //     await transportData.transport.connect({ dtlsParameters });
  //     console.log(`>> transport ${transportId} connected for peer ${peerId}`);
  //     return { connected: true };
  //   } catch (error) {
  //     console.error('connect-transport error:', error);
  //     client.emit('connect-transport-error', { error: error.message });
  //     return { error: error.message };
  //   }
  // }

private handleConnectTransport(client: Socket) {
    client.on('connect-transport', async (data: any, callback: (res: any) => void) => {
      const { roomId, peerId, dtlsParameters, transportId } = data;
      console.log(`[DEBUG] connect-transport for room: ${roomId}`);
      
      try {
        const room = this.roomService.getRoom(roomId);
        if (!room) {
          callback({ error: 'Room not found' });
          return;
        }
        
        const peer = room.peers.get(peerId);
        if (!peer) {
          callback({ error: 'Peer not found' });
          return;
        }
        
        const transportData = peer.transports.get(transportId);
        if (!transportData) {
          callback({ error: 'Transport not found' });
          return;
        }
        
        await transportData.transport.connect({ dtlsParameters });
        console.log(`>> transport ${transportId} connected`);
        callback({ connected: true });  // ✅ 직접 callback!
        
      } catch (error) {
        callback({ error: error.message });
      }
    });
  }


  
@SubscribeMessage('produce-data')
async handleProduceData(
  @MessageBody() data: { 
    roomId: string; 
    peerId: string; 
    transportId: string; 
    label: string; 
    protocol: string;
    sctpStreamParameters: any;
    appData?: any;
  },
  @ConnectedSocket() client: Socket,
) {
  console.log(`[PRODUCE-DATA] Received from ${client.id}:`, {
    roomId: data.roomId,
    peerId: data.peerId,
    label: data.label,
  });

  try {
    const { roomId, peerId, transportId, label, protocol, sctpStreamParameters, appData } = data;

    // 1. 방 가져오기
    const room = this.roomService.getRoom(roomId);
    if (!room) {
      console.error(`[PRODUCE-DATA] Room ${roomId} not found`);
      return { error: 'Room not found' };
    }

    // 2. Peer 가져오기
    const peer = room.peers.get(peerId);
    if (!peer) {
      console.error(`[PRODUCE-DATA] Peer ${peerId} not found`);
      return { error: 'Peer not found' };
    }

    // 3. Transport 찾기
    const transportData = peer.transports.get(transportId);
    if (!transportData) {
      console.error(`[PRODUCE-DATA] Transport ${transportId} not found`);
      return { error: 'Transport not found' };
    }

    console.log(`[PRODUCE-DATA] Creating data producer with label: ${label}`);

    // 4. DataProducer 생성
    const dataProducer: DataProducer = await transportData.transport.produceData({
      label,
      protocol,
      sctpStreamParameters,
      appData: { ...appData, peerId },
    });

    console.log(`✅ [PRODUCE-DATA] DataProducer created: ${dataProducer.id}`);

    // 5. DataProducer 저장
    if (!peer.dataProducers) {
      peer.dataProducers = new Map();
    }
    peer.dataProducers.set(dataProducer.id, { dataProducer });

    // 6. 세션 추적 (UnifiedSessionService 사용하는 경우)
    const userSession = this.unifiedSessionService.getUserBySocket(client.id);
    if (userSession) {
      this.unifiedSessionService.trackMediaSoupResource(
        userSession.userId, 
        roomId, 
        'dataProducer', 
        dataProducer.id
      );
    }

    // 7. DataProducer 이벤트 처리
    dataProducer.on('transportclose', () => {
      console.log(`[DATA-PRODUCER] Transport closed for data producer ${dataProducer.id}`);
      peer.dataProducers.delete(dataProducer.id);
    });

    // 8. 다른 피어들에게 알림
    client.to(roomId).emit('new-data-producer', {
      dataProducerId: dataProducer.id,
      peerId: peerId,
      label: dataProducer.label,
      roomId: roomId,
    });

    // 9. 성공 응답
    return { id: dataProducer.id };

  } catch (error) {
    console.error(`❌ [PRODUCE-DATA] Error:`, error);
    return { error: error.message };
  }
}

// ========================================
// 추가로 DataConsumer 핸들러도 필요할 수 있습니다
// ========================================

@SubscribeMessage('consume-data')
async handleConsumeData(
  @MessageBody() data: {
    roomId: string;
    peerId: string;
    dataProducerId: string;
    transportId: string;
  },
  @ConnectedSocket() client: Socket,
) {
  console.log(`[CONSUME-DATA] Received from ${client.id}:`, {
    roomId: data.roomId,
    dataProducerId: data.dataProducerId,
  });

  try {
    const { roomId, peerId, dataProducerId, transportId } = data;

    // 1. 방 가져오기
    const room = this.roomService.getRoom(roomId);
    if (!room) {
      console.error(`[CONSUME-DATA] Room ${roomId} not found`);
      return { error: 'Room not found' };
    }

    // 2. Peer 가져오기
    const peer = room.peers.get(peerId);
    if (!peer) {
      console.error(`[CONSUME-DATA] Peer ${peerId} not found`);
      return { error: 'Peer not found' };
    }

    // 3. Transport 찾기
    const transportData = peer.transports.get(transportId);
    if (!transportData) {
      console.error(`[CONSUME-DATA] Transport ${transportId} not found`);
      return { error: 'Transport not found' };
    }

    // 4. DataProducer 찾기 (다른 피어의 것)
    let dataProducer: DataProducer = null;
    for (const [pId, p] of room.peers) {
      if (p.dataProducers && p.dataProducers.has(dataProducerId)) {
        dataProducer = p.dataProducers.get(dataProducerId).dataProducer;
        break;
      }
    }

    if (!dataProducer) {
      console.error(`[CONSUME-DATA] DataProducer ${dataProducerId} not found`);
      return { error: 'DataProducer not found' };
    }

    console.log(`[CONSUME-DATA] Creating data consumer for data producer ${dataProducerId}`);

    // 5. DataConsumer 생성
    const dataConsumer: DataConsumer = await transportData.transport.consumeData({
      dataProducerId: dataProducer.id,
      appData: { peerId },
    });

    console.log(`✅ [CONSUME-DATA] DataConsumer created: ${dataConsumer.id}`);

    // 6. DataConsumer 저장
    if (!peer.dataConsumers) {
      peer.dataConsumers = new Map();
    }
    peer.dataConsumers.set(dataConsumer.id, { dataConsumer });

    // 7. 세션 추적
    const userSession = this.unifiedSessionService.getUserBySocket(client.id);
    if (userSession) {
      this.unifiedSessionService.trackMediaSoupResource(
        userSession.userId,
        roomId,
        'dataConsumer',
        dataConsumer.id
      );
    }

    // 8. DataConsumer 이벤트 처리
    dataConsumer.on('transportclose', () => {
      console.log(`[DATA-CONSUMER] Transport closed for data consumer ${dataConsumer.id}`);
      peer.dataConsumers.delete(dataConsumer.id);
    });

    // 9. 성공 응답
    return {
      id: dataConsumer.id,
      dataProducerId: dataProducer.id,
      sctpStreamParameters: dataConsumer.sctpStreamParameters,
      label: dataConsumer.label,
      protocol: dataConsumer.protocol,
    };

  } catch (error) {
    console.error(`❌ [CONSUME-DATA] Error:`, error);
    return { error: error.message };
  }
}





@SubscribeMessage('produce')
async handleProduce(
  @MessageBody() data: { roomId: string; peerId: string; kind: 'audio' | 'video'; transportId: string; rtpParameters: any ,appData: any; },
  @ConnectedSocket() client: Socket,
) {
  const { roomId, peerId, kind, transportId, rtpParameters, appData } = data;
  console.log(`[DEBUG] Produce request received for room: '${roomId}', peer: '${peerId}', kind: '${kind}', appData: '${appData}'`);

  const userSession = this.unifiedSessionService.getUserBySocket(client.id);
  if (!userSession) {
    return { error: 'User session not found' };
  }




  if (!roomId || typeof roomId !== 'string' || roomId.trim() === '') {
    console.error(`[DEBUG] produce error: Invalid roomId received: '${roomId}'`);
    return { error: 'Invalid room ID provided for produce.' };  // ✅ 수정 1
  }

  try {
    const producerId = await this.producerConsumerService.createProducer({
      roomId,
      peerId,
      transportId,
      kind,
      rtpParameters,
      appData: { ...appData }
    });

    this.unifiedSessionService.trackMediaSoupResource(
      userSession.userId, roomId, 'producer', producerId
    );

    client.to(roomId).emit('new-producer', { producerId, peerId, kind, roomId, appData });  // ✅ 수정 2
    console.log(`📢 [PRODUCE] Notified room ${roomId} about new ${kind} producer`);  // ✅ 수정 3

    return { producerId };
  } catch (error) {
    console.error(`produce error for client ${client.id} in room '${roomId}':`, error);
    return { error: error.message };  // ✅ 수정 4
  }
}

  @SubscribeMessage('consume')
  async handleConsume(@MessageBody() data, @ConnectedSocket() client: Socket) {
    const { roomId, peerId, producerId, rtpCapabilities, transportId } = data;
    // DEBUG LOG: 서버에서 수신한 roomId 확인
    console.log(`[DEBUG_SERVER_CONSUME] Received consume request. roomId: '${roomId}', peerId: '${peerId}', producerId: '${producerId}', transportId: '${transportId}'`);

    // roomId 유효성 검사 강화

const userSession = this.unifiedSessionService.getUserBySocket(client.id);
if (!userSession) {
  return { error: 'User session not found' };
}



    if (!roomId || typeof roomId !== 'string' || roomId.trim() === '') {
      console.error(`[DEBUG_SERVER_CONSUME] Invalid roomId received for consume: '${roomId}'`);
      client.emit('consume-error', { error: 'Invalid room ID provided for consume.' });
      return;
    }

    try {


      const { consumerData } = await this.producerConsumerService.createConsumer({ 
        roomId,
        peerId,
        transportId,
        producerId,
        rtpCapabilities,
      });




      // console.log(`[DEBUG_SERVER_CONSUME] ConsumerData to be sent to client:`, JSON.stringify(consumerData, null, 2));
      // console.log(`Consumer ${consumerData.id } created for peer ${peerId}, producer ${producerId} in room ${roomId}`);


      this.unifiedSessionService.trackMediaSoupResource(
  userSession.userId, roomId, 'consumer', consumerData.id 
);

      return {
        consumerData,
      };
    } catch (error) {
      console.error(`consume error for client ${client.id} in room '${roomId}':`, error);
      client.emit('consume-error', { error: error.message });
    }
  }





}