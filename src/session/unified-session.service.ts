// 통합 세션 관리 시스템
import { Injectable } from '@nestjs/common';
import { Pool } from 'pg';
import { Socket } from 'socket.io';
import { RecoveryService } from '../recovery/recovery.service';
import { RoomService } from '../mediasoup/room/room.service';
import { DatabaseSyncService } from '../database/database-sync.service';
export interface UnifiedUserSession {
  // 영구 식별자 (DB 기준)
  userId: string;                    // DB primary key
  
  // 현재 연결 정보
  currentSocketId: string;           // 현재 활성 소켓 ID
  connectedAt: Date;
  lastActivity: Date;
  
  // 사용자 정보
  userInfo: {
    nickname: string;
    profileColor: string;
    email?: string;
  };
  
  // 현재 참여 상태
  activeRooms: Map<string, {
    roomId: string;
    joinedAt: Date;
    role: 'host' | 'participant';
    mediaState: {
      video: boolean;
      audio: boolean;
      screen: boolean;
    };
  }>;
  
  // MediaSoup 리소스 추적
  mediaSoupResources: {
    [roomId: string]: {
      transports: string[];           // Transport IDs
      producers: string[];            // Producer IDs  
      consumers: string[];            // Consumer IDs
      dataProducers: string[];        // DataProducer IDs
      dataConsumers: string[];        // DataConsumer IDs
    };
  };
  
  // 이전 세션 정보 (정리용)
  previousSessions: Array<{
    socketId: string;
    disconnectedAt: Date;
    cleanedUp: boolean;
  }>;
}

@Injectable()
export class UnifiedSessionService {


  private server: any; 
  // 🔥 핵심: userId 기준 통합 세션 관리
  private activeSessions = new Map<string, UnifiedUserSession>();
  private socketToUserId = new Map<string, string>();
  
  constructor(
    private readonly pool: Pool,
    private readonly recoveryService: RecoveryService,
    private readonly roomService: RoomService,
  ) {}

 setServer(server: any): void {
    this.server = server;
    console.log('[UNIFIED_SESSION] Server instance set for socket management');
  }
  // 🆕 누락된 메서드 추가
  private async forceRemoveFromRoom(roomId: string, socketId: string, userId: string): Promise<void> {
    try {
      const room = this.roomService.getRoom(roomId);
      if (!room) return;

      // RoomService를 통해 피어 제거
      this.roomService.removePeerFromRoom(roomId, socketId);
      
      console.log(`[FORCE_REMOVE] Removed peer ${socketId}/${userId} from room ${roomId}`);
    } catch (error) {
      console.error(`[FORCE_REMOVE_ERROR] Error removing peer ${socketId}:`, error.message);
    }
  }

  // 🆕 누락된 메서드 추가
  private forceClosePeerResources(peer: any): void {
    try {
      // Producers 정리
      if (peer.producers) {
        for (const wrappedProducer of peer.producers.values()) {
          try {
            wrappedProducer.producer.close();
          } catch (e) {
            console.error(`Error closing producer:`, e);
          }
        }
        peer.producers.clear();
      }

      // Consumers 정리  
      if (peer.consumers) {
        for (const wrappedConsumer of peer.consumers.values()) {
          try {
            wrappedConsumer.consumer.close();
          } catch (e) {
            console.error(`Error closing consumer:`, e);
          }
        }
        peer.consumers.clear();
      }

      // DataProducers 정리
      if (peer.dataProducers) {
        for (const wrappedDataProducer of peer.dataProducers.values()) {
          try {
            wrappedDataProducer.dataProducer.close();
          } catch (e) {
            console.error(`Error closing dataProducer:`, e);
          }
        }
        peer.dataProducers.clear();
      }

      // DataConsumers 정리
      if (peer.dataConsumers) {
        for (const wrappedDataConsumer of peer.dataConsumers.values()) {
          try {
            wrappedDataConsumer.dataConsumer.close();
          } catch (e) {
            console.error(`Error closing dataConsumer:`, e);
          }
        }
        peer.dataConsumers.clear();
      }

      // Transports 정리
      if (peer.transports) {
        for (const wrappedTransport of peer.transports.values()) {
          try {
            wrappedTransport.transport.close();
          } catch (e) {
            console.error(`Error closing transport:`, e);
          }
        }
        peer.transports.clear();
      }

      console.log(`[FORCE_CLOSE] All peer resources closed`);
    } catch (error) {
      console.error(`[FORCE_CLOSE_ERROR] Error closing peer resources:`, error);
    }
  }

  // 🚀 사용자 세션 등록/갱신 (재연결 대응)
// src/session/unified-session.service.ts

// src/session/unified-session.service.ts

async registerOrUpdateSession(
  userId: string, 
  socketId: string, 
  userInfo: any
): Promise<{ isReconnection: boolean; cleanedResources: string[] }> {
  
  console.log(`[SESSION] Registering user ${userId} with socket ${socketId}`);
  
  let existingSession = this.activeSessions.get(userId);
  let cleanedResources: string[] = [];
  let isReconnection = false;

  // 1. [방어 로직] 자기 자신이 등록 요청한 경우 (새로고침 없이 중복 호출 등)
  // 이건 죽이면 안 되므로 갱신만 하고 빠져나갑니다.
  if (existingSession && existingSession.currentSocketId === socketId) {
      console.log(`[SESSION] Duplicate registration for same socket ${socketId}. Skipping cleanup.`);
      existingSession.lastActivity = new Date();
      existingSession.userInfo = { ...existingSession.userInfo, ...userInfo };
      return { isReconnection: false, cleanedResources: [] };
  }

  // 2. [핵심 변경] 재연결(다른 소켓)인 경우 -> "전부 죽이고 시작"
  if (existingSession) {
      console.log(`[SESSION] Reconnection detected. KILLING old session resources first.`);
      isReconnection = true;

      const oldSocketId = existingSession.currentSocketId;

      // 🔥 [핵심] 구 소켓을 완전히 정리 - disconnectUser 호출
      console.log(`[SESSION] Calling disconnectUser for old socket: ${oldSocketId}`);
      await this.disconnectUser(oldSocketId);
      cleanedResources.push(`socket_${oldSocketId}_disconnected`);

      // 📝 이전 세션 기록 남기기 (로그용)
      existingSession.previousSessions.push({
        socketId: oldSocketId,
        disconnectedAt: new Date(),
        cleanedUp: true,
      });

      // ✅ 이제 깨끗해진 세션 객체에 "새 소켓 정보" 덮어쓰기
      existingSession.currentSocketId = socketId;
      existingSession.connectedAt = new Date();
      existingSession.lastActivity = new Date();
      existingSession.userInfo = { ...existingSession.userInfo, ...userInfo };
      
      // activeRooms 초기화 (구 세션의 방 정보는 disconnectUser에서 이미 정리됨)
      existingSession.activeRooms.clear();

  } else {
      // 3. 신규 세션 생성 (아예 없는 유저)
      this.activeSessions.set(userId, {
        userId,
        currentSocketId: socketId,
        connectedAt: new Date(),
        lastActivity: new Date(),
        userInfo,
        activeRooms: new Map(),
        mediaSoupResources: {},
        previousSessions: [],
      });
  }
  
  // 4. 마지막으로 새 소켓 등록 (이제 이 소켓이 유일한 주인임)
  this.socketToUserId.set(socketId, userId);
  
  // 5. DB 상태 업데이트
  try {
      await this.updateUserConnectionStatus(userId, socketId, true);
  } catch (e) {
      console.error('[DB_UPDATE_SKIP] Error updating status in register');
  }
  
  console.log(`[SESSION] User ${userId} session updated. New socket: ${socketId}, Reconnection: ${isReconnection}`);
  
  return { isReconnection, cleanedResources };
}
// 🆕 소켓 객체 조회 헬퍼 메서드
private getSocketById(socketId: string): any {
  try {
    // SignalingGateway의 server 인스턴스에서 소켓 조회
    if (this.server && this.server.sockets) {
      return this.server.sockets.sockets.get(socketId);
    }
    return null;
  } catch (error) {
    console.error(`[SOCKET_LOOKUP_ERROR] Failed to find socket ${socketId}:`, error);
    return null;
  }
}

private async cleanupPreviousSession(
  userId: string, 
  session: UnifiedUserSession
): Promise<string[]> {
  const cleanedResources: string[] = [];
  const oldSocketId = session.currentSocketId;
  
  console.log(`[CLEANUP] Starting cleanup for ${userId}, old socket: ${oldSocketId}`);
  
  // 1. 모든 참여 방에서 제거 (논리적 퇴장)
  for (const [roomId, roomInfo] of session.activeRooms) {
    try {
      await this.forceRemoveFromRoom(roomId, oldSocketId, userId);
      cleanedResources.push(`room:${roomId}`);
    } catch (error) {
      console.error(`[CLEANUP_ERROR] Failed to remove from room ${roomId}:`, error);
    }
  }
  
  // 2. MediaSoup 리소스 정리 (카메라/마이크 끔)
  for (const [roomId, resources] of Object.entries(session.mediaSoupResources)) {
    const room = this.roomService.getRoom(roomId);
    if (!room) continue;
    
    try {
      const peer = room.peers.get(oldSocketId);
      if (peer) {
        this.forceClosePeerResources(peer);
        cleanedResources.push(`mediasoup:${roomId}:${oldSocketId}`);
      }
    } catch (error) {
      console.error(`[CLEANUP_ERROR] Failed to cleanup MediaSoup resources:`, error);
    }
  }
  
  // 3. 메모리 세션 초기화
  session.activeRooms.clear();
  session.mediaSoupResources = {};
  
  // 🆕 4. 실제 소켓 객체 찾아서 강제 연결 해제
  try {
    const oldSocket = this.getSocketById(oldSocketId);
    if (oldSocket) {
      console.log(`[CLEANUP] Force disconnecting old socket: ${oldSocketId}`);
      
      // 클라이언트에게 강제 연결 해제 알림
      oldSocket.emit('force-disconnect', { 
        reason: 'New session detected from same user',
        newConnection: true
      });
      
      // 실제 소켓 연결 강제 해제
      oldSocket.disconnect(true);
      cleanedResources.push(`socket:${oldSocketId}`);
      
    } else {
      console.log(`[CLEANUP] Old socket ${oldSocketId} not found (already disconnected)`);
    }
  } catch (error) {
    console.error(`[CLEANUP_ERROR] Failed to disconnect old socket:`, error);
  }
  
  // 5. Recovery Service 동기화
  this.recoveryService.removeUserFromAllRooms(userId);
  
  console.log(`[CLEANUP] Completed cleanup for ${userId}. Cleaned: ${cleanedResources.length} resources`);
  return cleanedResources;
}






  // 🚀 방 입장 시 통합 상태 업데이트
  async joinRoom(
    userId: string, 
    roomId: string, 
    socketId: string,
    role: 'host' | 'participant' = 'participant'
  ): Promise<void> {
    
    const session = this.activeSessions.get(userId);
    if (!session) {
      throw new Error(`Session not found for user ${userId}`);
    }
    
    // 1. 세션에 방 참여 기록
    session.activeRooms.set(roomId, {
      roomId,
      joinedAt: new Date(),
      role,
      mediaState: { video: false, audio: false, screen: false }
    });
    
    // 2. MediaSoup 리소스 추적 초기화
    session.mediaSoupResources[roomId] = {
      transports: [],
      producers: [],
      consumers: [],
      dataProducers: [],
      dataConsumers: [],
    };
    
    // 3. Recovery Service 동기화
    // this.recoveryService.addParticipantToRoom(roomId, userId);
    
    // 4. DB 참여 기록 업데이트
    await this.updateRoomParticipation(userId, roomId, 'joined');
    
    console.log(`[SESSION] User ${userId} joined room ${roomId}`);
  }

  // 🚀 MediaSoup 리소스 추적 업데이트
  trackMediaSoupResource(
    userId: string,
    roomId: string,
    resourceType: 'transport' | 'producer' | 'consumer' | 'dataProducer' | 'dataConsumer',
    resourceId: string
  ): void {
    const session = this.activeSessions.get(userId);
    if (!session || !session.mediaSoupResources[roomId]) return;
    
    const resources = session.mediaSoupResources[roomId];
    
    switch (resourceType) {
      case 'transport':
        resources.transports.push(resourceId);
        break;
      case 'producer':
        resources.producers.push(resourceId);
        break;
      case 'consumer':
        resources.consumers.push(resourceId);
        break;
      case 'dataProducer':
        resources.dataProducers.push(resourceId);
        break;
      case 'dataConsumer':
        resources.dataConsumers.push(resourceId);
        break;
    }
    
    session.lastActivity = new Date();
  }

  async disconnectUser(socketId: string): Promise<void> {


  console.log(`[DISCONNECT] Starting cleanup for socket: ${socketId}`);

  // 🔥 [단순화] socketId만으로 모든 방에서 리소스 완전 파괴
  try {
    const removedFromRooms = this.roomService.removeSocketFromAllRooms(socketId);
    console.log(`[CLEANUP] Socket ${socketId} removed from rooms: [${removedFromRooms.join(', ')}]`);
  } catch (error) {
    console.error(`[CLEANUP_ERROR] Failed to destroy resources for socket ${socketId}:`, error);
  }

  // 🆕 소켓 자체도 강제로 끊기
  try {
    if (this.server) {
      const socket = this.server.sockets.sockets.get(socketId);
      if (socket) {
        console.log(`[SOCKET_DISCONNECT] Forcefully disconnecting socket ${socketId}`);
        socket.emit('force-disconnect', { reason: 'Session cleanup' });
        socket.disconnect(true); // 강제 연결 해제
        console.log(`[SOCKET_DISCONNECT] Socket ${socketId} forcefully disconnected`);
      } else {
        console.log(`[SOCKET_DISCONNECT] Socket ${socketId} not found in server sockets`);
      }
    }
  } catch (error) {
    console.error(`[SOCKET_DISCONNECT_ERROR] Failed to disconnect socket ${socketId}:`, error);
  }

  // 매핑 제거
  const userId = this.socketToUserId.get(socketId);
  if (userId) {
    this.socketToUserId.delete(socketId);
    
    // 해당 유저의 세션도 정리 (있으면)
    const session = this.activeSessions.get(userId);
    if (session && session.currentSocketId === socketId) {
      this.activeSessions.delete(userId);
      
      // DB 상태 업데이트 
      await this.updateUserConnectionStatus(userId, socketId, false);
    }
  }
  
  console.log(`[DISCONNECT_COMPLETE] Socket ${socketId} cleanup finished`);
}
  // 🚀 사용자 연결 해제 처리
  // async disconnectUser(socketId: string): Promise<void> {
  //   const userId = this.socketToUserId.get(socketId);
  //   if (!userId) return;
    
  //   const session = this.activeSessions.get(userId);
  //   if (!session) return;
    
  //   console.log(`[DISCONNECT] User ${userId} disconnected (socket: ${socketId})`);
    
  //   // 모든 리소스 정리
  //   await this.cleanupPreviousSession(userId, session);
    
  //   // 세션 제거
  //   this.activeSessions.delete(userId);
  //   this.socketToUserId.delete(socketId);
    
  //   // DB 상태 업데이트
  //   await this.updateUserConnectionStatus(userId, socketId, false);
  // }

  // 🔍 헬퍼 메서드들
  getUserSession(userId: string): UnifiedUserSession | undefined {
    return this.activeSessions.get(userId);
  }
  
  getUserBySocket(socketId: string): UnifiedUserSession | undefined {
    const userId = this.socketToUserId.get(socketId);
    return userId ? this.activeSessions.get(userId) : undefined;
  }
  
  getAllActiveSessions(): UnifiedUserSession[] {
    return Array.from(this.activeSessions.values());
  }
  
  // DB 업데이트 메서드들
  private async updateUserConnectionStatus(userId: string, socketId: string, connected: boolean) {
    try {
      const query = `
        UPDATE users 
        SET is_online = $1, 
            last_active_at = NOW() 
        WHERE user_id = $2
      `;
      await this.pool.query(query, [connected, userId]);
      console.log(`[DB] User ${userId} status updated: ${connected ? 'ONLINE' : 'OFFLINE'}`);
    } catch (error) {
      console.error(`[DB_ERROR] Failed to update user status:`, error);
    }
  }

  // 🆕 [추가] DB 방 참여 상태 업데이트 구현 예시
  private async updateRoomParticipation(userId: string, roomId: string, action: 'joined' | 'left') {
    try {
      if (action === 'joined') {
        // room_participants 테이블에 추가하는 로직이 RecoveryService나 다른 곳에 있다면 중복 주의
        // 여기서는 로그만 남기거나 필요한 비즈니스 로직 수행
      } else {
        const query = `
            UPDATE room_participants
            SET left_at = NOW()
            WHERE user_id = $1 AND room_id = $2 AND left_at IS NULL
        `;
        await this.pool.query(query, [userId, roomId]);
      }
    } catch (error) {
      console.error(`[DB_ERROR] Failed to update room participation:`, error);
    }
  }
}