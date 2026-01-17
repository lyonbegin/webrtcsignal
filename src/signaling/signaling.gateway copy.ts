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
  ) {}

  afterInit() {
    console.log(`Server initialized`);
  }

  handleConnection(client: Socket) {
    console.log(`Client connected: ${client.id}`);
    client.emit('room-list-updated', { rooms: this.roomService.getRoomIds() });

client.emit("init-room");
  
  }


  @SubscribeMessage('init-room-wb') // Excalidraw 클라이언트가 보내는 이벤트 이름과 일치

 async handleinitroomwb( // Mediasoup용 join-room과 구별하기 위해 이름 변경
    @MessageBody() roomID: string, // Excalidraw 룸 ID는 문자열 타입입니다.
    @ConnectedSocket() client: Socket,
  ) {

  client.emit("init-room");////이거 통합시 수정    입장도 안했는데   방먼저 만들고 있음 화이트보드

  }



async handleDisconnect(client: Socket) {
    console.log(`Client disconnected: ${client.id}`);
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

      const dataProducer = await transport.produceData({
        sctpStreamParameters,
        label,
        protocol,
        appData,
      });

      console.log(`[SERVER_DATAPRODUCER] DataProducer created successfully for peer ${peerId}:`);
      console.log(`[SERVER_DATAPRODUCER]   ID: ${dataProducer.id}`);
      console.log(`[SERVER_DATAPRODUCER]   Label: ${dataProducer.label}`);
      console.log(`[SERVER_DATAPRODUCER]   Protocol: ${dataProducer.protocol}`);

      if (!peer.dataProducers) {
        peer.dataProducers = new Map();
      }
      peer.dataProducers.set(dataProducer.id, { dataProducer: dataProducer });

      dataProducer.on('transportclose', () => {
        console.log(`[SERVER_DATAPRODUCER_EVENT] DataProducer ${dataProducer.id} transport closed.`);
        if (peer.dataProducers) peer.dataProducers.delete(dataProducer.id);
      });
      // Mediasoup v3 API changes: 'close' event for DataProducer is '@close'
      dataProducer.on('@close', () => { 
        console.log(`[SERVER_DATAPRODUCER_EVENT] DataProducer ${dataProducer.id} closed.`);
        if (peer.dataProducers) peer.dataProducers.delete(dataProducer.id);
        for (const otherPeer of room.peers.values()) {
            if (otherPeer.id !== peer.id) {
                otherPeer.clientSocket.emit('data-producer-closed', { dataProducerId: dataProducer.id, peerId: peer.id, roomId: roomId });
            }
        }
      });

      for (const otherPeer of room.peers.values()) {
        if (otherPeer.id !== peer.id) {
          console.log(`[SERVER_DATAPRODUCER] roomId ${roomId} Notifying peer ${otherPeer.id} about new data producer from ${peer.id}.`);


          otherPeer.clientSocket.emit('new-data-producer', {
            dataProducerId: dataProducer.id,
            peerId: peer.id,
            label: dataProducer.label,
            protocol: dataProducer.protocol,
            sctpStreamParameters: dataProducer.sctpStreamParameters,
            roomId: roomId,
            appData: dataProducer.appData,
          });

// otherPeer.clientSocket.emit('new-data-producer', {
//             dataProducerId: dataProducer.id,
//             peerId: peer.id,
//             label: dataProducer.label,
//             protocol: dataProducer.protocol,
//             sctpStreamParameters: dataProducer.sctpStreamParameters,
//             roomId: roomId,
//             appData: "sdhfkgjhdfkjghkjdfshkghk5555555555555555555",
//           });


        }
      }

      console.log(`[SERVER_DATAPRODUCER] Sending response to client ${peerId}: { dataProducerId: ${dataProducer.id} }`);
      return { dataProducerId: dataProducer.id };

    } catch (error) {
      console.error(`[SERVER_DATAPRODUCER_ERROR] Error in handleCreateDataProducer for peer ${peerId}: ${error.message}`);
      console.error(`[SERVER_DATAPRODUCER_ERROR] Stack: ${error.stack}`);
      return { error: `Failed to create data producer: ${error.message}` };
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
    @MessageBody() dto: JoinChannelDto,
    @ConnectedSocket() client: Socket,
  ) {
    const { roomId, peerId } = dto;
    console.log(`Client ${client.id} (${peerId}) attempting to join room: ${roomId}`);


     

    try {
      const room = this.roomService.getRoom(roomId);
      if (!room) {
        console.error(`Attempt to join non-existent room: ${roomId}`);
        return { error: `Room ${roomId} does not exist.` };
      }
      
      // roomService.addPeerToRoom 호출 시 client 소켓 인자 전달
      this.roomService.addPeerToRoom(roomId, peerId, client); 

      const currentPeer = room.peers.get(peerId); 
      if (!currentPeer) {
          console.error(`[SERVER_JOINCHANNEL_ERROR] Peer ${peerId} not found in room after addPeerToRoom.`);
          return { error: `Internal server error: Peer not initialized.` };
      }

      // createWebRtcTransport 호출 시 client 소켓 인자 전달
      const sendTransportOptions =
        await this.transportService.createWebRtcTransport(
          roomId,
          peerId,
          'send',
          client, 
        );

      const recvTransportOptions =
        await this.transportService.createWebRtcTransport(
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
                appData: wrappedProducer.producer.appData,
            });
          }

          if (peer.dataProducers) {
            for (const wrappedDataProducer of peer.dataProducers.values()) {
              const dataProducer = wrappedDataProducer.dataProducer;


              // 핵심 디버깅: dataProducer.id의 유효성 확인
            if (!dataProducer || !dataProducer.id) {
                console.error(`[SERVER_JOINCHANNEL_ERROR] Found an existing data producer with undefined ID for peer ${otherPeerId}. Skipping.`);
                continue; // ID가 없는 DataProducer는 건너뜀
            }

            console.log(`[SERVER_JOINCHANNEL_DEBUG] Adding existing data producer to list: ID=${dataProducer.id}, Peer=${otherPeerId}`);



              existingDataProducers.push({
                  id: dataProducer.id,
                  peerId: otherPeerId,
                  label: dataProducer.label,
                  protocol: dataProducer.protocol,
                  sctpStreamParameters: dataProducer.sctpStreamParameters,
                  roomId: roomId, // <--- **여기서 roomId를 명시적으로 전달합니다!**
                  appData: dataProducer.appData,
              });
            }
          }
        }
      }

      console.log(`[SERVER_JOINCHANNEL] Found ${existingDataProducers.length} existing data producers for room ${roomId}.`);

      client.emit('update-peer-list', { peerIds: currentPeerIds });

      client.to(roomId).emit('new-peer', { peerId });
      console.log(`Client ${client.id} joined room ${roomId}. Peers in room: ${currentPeerIds.length}`);




      // const result = await this.handleExcalidrawJoinRoom(roomId,client);
      return {
         peerId: peerId, 
        sendTransportOptions,
        recvTransportOptions,
        rtpCapabilities: room.router.router.rtpCapabilities,
        sctpCapabilities: room.sctpCapabilities, // SCTP Capabilities 전달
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
  @SubscribeMessage('connect-transport')
  async handleConnectTransport(
    @MessageBody() data,
    @ConnectedSocket() client: Socket,
  ) {
    const { roomId, peerId, dtlsParameters, transportId } = data;
    console.log(`[DEBUG] connect-transport received for room: '${roomId}', peer: '${peerId}', transportId: '${transportId}'`);

    const room = this.roomService.getRoom(roomId);
    if (!room) {
      console.error(`[DEBUG] connect-transport error: Room '${roomId}' not found.`);
      return { error: 'Room not found' };
    }
    console.log(`[DEBUG] Room '${roomId}' found. Peers in room: ${Array.from(room.peers.keys()).join(', ')}`);

    const peer = room.peers.get(peerId);
    if (!peer) {
      console.error(`[DEBUG] connect-transport error: Peer '${peerId}' not found in room '${roomId}' after room lookup.`);
      console.error(`[DEBUG] Available transports for peer '${peerId}':`, Array.from(peer.transports.keys()));
      return { error: 'Peer not found' };
    }
    console.log(`[DEBUG] Peer '${peerId}' found. Transports for this peer: ${Array.from(peer.transports.keys()).join(', ')}`);

    const transportData = peer.transports.get(transportId);
    if (!transportData) {
      console.error(`[DEBUG] connect-transport error: Transport '${transportId}' not found for peer '${peerId}' in room '${roomId}'.`);
      console.error(`[DEBUG] Available transports for peer '${peerId}':`, Array.from(peer.transports.keys()));
      return { error: 'Transport not found' };
    }
    console.log(`[DEBUG] Transport '${transportId}' found for peer '${peerId}'.`);

    try {
      await transportData.transport.connect({ dtlsParameters });
      console.log(`>> transport ${transportId} connected for peer ${peerId}`);
      return { connected: true };
    } catch (error) {
      console.error('connect-transport error:', error);
      client.emit('connect-transport-error', { error: error.message });
      return { error: error.message };
    }
  }

  @SubscribeMessage('produce')
  async handleProduce(
    @MessageBody() data: { roomId: string; peerId: string; kind: 'audio' | 'video'; transportId: string; rtpParameters: any },
    @ConnectedSocket() client: Socket,
  ) {
    const { roomId, peerId, kind, transportId, rtpParameters } = data;
    console.log(`[DEBUG] Produce request received for room: '${roomId}', peer: '${peerId}', kind: '${kind}', transportId: '${transportId}'`);

    if (!roomId || typeof roomId !== 'string' || roomId.trim() === '') {
      console.error(`[DEBUG] produce error: Invalid roomId received: '${roomId}'`);
      client.emit('produce-error', { error: 'Invalid room ID provided for produce.' });
      return;
    }

    try {
      const producerId = await this.producerConsumerService.createProducer({
        roomId,
        peerId,
        transportId,
        kind,
        rtpParameters,
      });

      // 변경: new-producer 이벤트에 roomId도 함께 전송
      client.to(roomId).emit('new-producer', { producerId, peerId, kind, roomId });
      console.log(`Producer ${producerId} created for peer ${peerId}, kind ${kind} in room ${roomId}`);

      return { producerId };
    } catch (error) {
      console.error(`produce error for client ${client.id} in room '${roomId}':`, error);
      client.emit('produce-error', { error: error.message });
    }
  }

  @SubscribeMessage('consume')
  async handleConsume(@MessageBody() data, @ConnectedSocket() client: Socket) {
    const { roomId, peerId, producerId, rtpCapabilities, transportId } = data;
    // DEBUG LOG: 서버에서 수신한 roomId 확인
    console.log(`[DEBUG_SERVER_CONSUME] Received consume request. roomId: '${roomId}', peerId: '${peerId}', producerId: '${producerId}', transportId: '${transportId}'`);

    // roomId 유효성 검사 강화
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


      console.log(`[DEBUG_SERVER_CONSUME] ConsumerData to be sent to client:`, JSON.stringify(consumerData, null, 2));
      console.log(`Consumer ${consumerData.id } created for peer ${peerId}, producer ${producerId} in room ${roomId}`);

      return {
        consumerData,
      };
    } catch (error) {
      console.error(`consume error for client ${client.id} in room '${roomId}':`, error);
      client.emit('consume-error', { error: error.message });
    }
  }





}