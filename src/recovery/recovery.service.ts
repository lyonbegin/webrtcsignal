import { Injectable, OnModuleInit } from '@nestjs/common';
import { Pool } from 'pg';

// ✅ 타입 정의
export interface UserInfo {
  userId: string;
  nickname: string;
  profileColor: string;
  createdAt: Date;
}

export interface RoomInfo {
  roomId: string;
  objectId: string;
  roomName: string;
  botType: string;
  hostUserId: string;
  isPublic: boolean;
  maxParticipants: number;
  contentType: string;
  thumbnail: string;
  contentTitle: string;
  keyword: string;
  createdAt: Date;
  participantCount?: number;
}

export interface ParticipantInfo {
  userId: string;
  nickname: string;
  profileColor: string;
  role: 'host' | 'participant';
  notificationEnabled: boolean;
  isMuted: boolean;
  joinedAt: string;
  leftAt: string | null;
}

@Injectable()
export class RecoveryService implements OnModuleInit {
  private pool: Pool;
  
  // 🆕 5가지 메모리 구조
  private roomsMemory = new Map<string, RoomInfo>();             // roomId → room 정보
  private objectRoomsMemory = new Map<string, string[]>();       // objectId → roomId[]
  private roomParticipantsMemory = new Map<string, ParticipantInfo[]>(); // roomId → participants[]
  private userRoomsMemory = new Map<string, string[]>();         // userId → roomId[]
  private usersMemory = new Map<string, UserInfo>();             // userId → user 정보

 private initResolve: () => void;
  public readonly initializationDone: Promise<void>;


constructor() {
  this.initializationDone = new Promise((resolve) => {
    this.initResolve = resolve;
  });

  // ✅ 환경 변수 사용
  this.pool = new Pool({
    connectionString: process.env.DATABASE_URL || 'postgresql://postgres:1234@127.0.0.1:5432/ens_db',
  });
}
  // 1. 서버 시작 시 DB 데이터 복원
  async onModuleInit() {
    console.log('');
    console.log('━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━');
    console.log('🔄 [Recovery] 서버 상태 복원 시작...');
    console.log('━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━');
    
    // await this.recoverServerState();

    // 🚀 [추가] 로직이 다 끝난 후, 기다리고 있는 녀석들에게 "완료됐다"고 알림
    this.initResolve();
    
    console.log('━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━');
    console.log('✅ [Recovery] 서버 준비 완료! (DB -> Memory)');
    console.log(`   👉 로드된 방 개수: ${this.roomsMemory.size}`);
    console.log('━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━');
    console.log('');
  }

  // 🚀 [Gateway용] 메모리에 있는 모든 방 정보 반환 (서버 시작 시 WebRTC 로딩용)
  getAllRoomsInMemory(): RoomInfo[] {
    return Array.from(this.roomsMemory.values());
  }

  private async recoverServerState() {
    try {
      // 0. 모든 유저 조회
      const usersQuery = `
        SELECT user_id, nickname, profile_color, created_at
        FROM users
        ORDER BY created_at DESC
      `;
      const usersResult = await this.pool.query(usersQuery);
      
      for (const user of usersResult.rows) {
        this.usersMemory.set(user.user_id, {
          userId: user.user_id,
          nickname: user.nickname,
          profileColor: user.profile_color,
          createdAt: user.created_at,
        });
        this.userRoomsMemory.set(user.user_id, []); // 빈 배열로 초기화
      }
      
      console.log(`👥 [Recovery] ${usersResult.rows.length}명 유저 데이터 로드`);

      // 1. 모든 방 조회 (삭제되지 않은 방만)
      const roomsQuery = `
        SELECT 
          r.room_id, r.object_id, r.room_name, r.bot_type, r.host_user_id, 
          r.is_public, r.max_participants, r.created_at,
          o.content_type, o.thumbnail_url, o.title as content_title, o.keyword
        FROM rooms r
        JOIN objects o ON r.object_id = o.object_id
    
        ORDER BY r.created_at DESC
      `;
      
      const roomsResult = await this.pool.query(roomsQuery);
      console.log(`📦 [Recovery] ${roomsResult.rows.length}개 방 데이터 로드`);

      // 2. 방 정보 저장 + 매핑
      for (const room of roomsResult.rows) {
        // 2-1. 방 정보 저장
        const roomInfo: RoomInfo = {
          roomId: room.room_id,
          objectId: room.object_id,
          roomName: room.room_name,
          botType: room.bot_type,
          hostUserId: room.host_user_id,
          isPublic: room.is_public,
          maxParticipants: room.max_participants,
          contentType: room.content_type,
          thumbnail: room.thumbnail_url,
          contentTitle: room.content_title,
          keyword: room.keyword,
          createdAt: room.created_at,
        };
        this.roomsMemory.set(room.room_id, roomInfo);

        // 2-2. objectId → roomId 매핑
        if (!this.objectRoomsMemory.has(room.object_id)) {
          this.objectRoomsMemory.set(room.object_id, []);
        }
        this.objectRoomsMemory.get(room.object_id)!.push(room.room_id);

        // 2-3. 방 참여자 조회
        const participantsQuery = `
          SELECT rp.user_id, u.nickname, u.profile_color, rp.role, rp.notification_enabled, rp.is_muted, rp.joined_at
          FROM room_participants rp
          JOIN users u ON rp.user_id = u.user_id
          WHERE rp.room_id = $1 AND rp.left_at IS NULL
          ORDER BY rp.joined_at
        `;
        
        const participantsResult = await this.pool.query(participantsQuery, [room.room_id]);
        const participants: ParticipantInfo[] = participantsResult.rows.map(p => ({
          userId: p.user_id,
          nickname: p.nickname,
          profileColor: p.profile_color,
          role: p.role,
          notificationEnabled: p.notification_enabled,
          isMuted: p.is_muted,
          joinedAt: p.joined_at,
          leftAt: null,
        }));

        // 2-4. roomId → participants 저장
        this.roomParticipantsMemory.set(room.room_id, participants);

        // 2-5. userId → roomId 매핑
        for (const participant of participants) {
          if (this.userRoomsMemory.has(participant.userId)) {
            this.userRoomsMemory.get(participant.userId)!.push(room.room_id);
          }
        }
      }

    } catch (error) {
      console.error('❌ [Recovery] 복원 실패:', error);
    }
  }

  // 🆕 방 생성 시 메모리에 추가 (Gateway에서 호출)
  addRoomToMemory(roomData: RoomInfo) {
    // 1. roomsMemory에 추가
    this.roomsMemory.set(roomData.roomId, roomData);

    // 2. objectRoomsMemory 업데이트
    if (!this.objectRoomsMemory.has(roomData.objectId)) {
      this.objectRoomsMemory.set(roomData.objectId, []);
    }
    this.objectRoomsMemory.get(roomData.objectId)!.push(roomData.roomId);

    // 3. roomParticipantsMemory 초기화
    this.roomParticipantsMemory.set(roomData.roomId, []);

    console.log(`💾 [Memory] 방 추가됨: ${roomData.roomName} (${roomData.roomId})`);
  }
removeUserFromAllRooms(userId: string): void {
  console.log(`[RECOVERY] Removing user ${userId} from all rooms in memory`);
  
  // 1. 해당 사용자가 참여한 모든 방 목록 가져오기
  const userRooms = this.userRoomsMemory.get(userId) || [];
  
  if (userRooms.length === 0) {
    console.log(`[RECOVERY] User ${userId} is not in any rooms`);
    return;
  }

  console.log(`[RECOVERY] User ${userId} is in ${userRooms.length} rooms: ${userRooms.join(', ')}`);

  // 2. 각 방에서 해당 사용자 제거
  for (const roomId of userRooms) {
    const participants = this.roomParticipantsMemory.get(roomId) || [];
    const initialLength = participants.length;
    
    // 해당 사용자를 제거한 새 참여자 목록 생성
    const updatedParticipants = participants.filter(participant => 
      participant.userId !== userId
    );
    
    // 업데이트된 참여자 목록 저장
    this.roomParticipantsMemory.set(roomId, updatedParticipants);
    
    if (updatedParticipants.length !== initialLength) {
      console.log(`[RECOVERY] Removed user ${userId} from room ${roomId} (${initialLength} -> ${updatedParticipants.length})`);
    }
  }

  // 3. 사용자의 방 목록 비우기
  this.userRoomsMemory.set(userId, []);
  
  console.log(`[RECOVERY] User ${userId} removed from all rooms`);
}
  // 🆕 방 삭제 시 메모리 정리 (Gateway에서 호출 - 방 폭파 시)
  removeRoomSync(roomId: string) {
    const room = this.roomsMemory.get(roomId);
    if (!room) return;

    // 1. objectRoomsMemory에서 제거
    const objectRooms = this.objectRoomsMemory.get(room.objectId);
    if (objectRooms) {
        const updatedObjectRooms = objectRooms.filter(id => id !== roomId);
        if (updatedObjectRooms.length === 0) {
            this.objectRoomsMemory.delete(room.objectId);
        } else {
            this.objectRoomsMemory.set(room.objectId, updatedObjectRooms);
        }
    }

    // 2. 해당 방에 있던 유저들의 방 목록(userRoomsMemory) 정리
    const participants = this.roomParticipantsMemory.get(roomId) || [];
    participants.forEach(p => {
        const userRooms = this.userRoomsMemory.get(p.userId) || [];
        const updatedUserRooms = userRooms.filter(id => id !== roomId);
        this.userRoomsMemory.set(p.userId, updatedUserRooms);
    });

    // 3. 메인 메모리 삭제
    this.roomParticipantsMemory.delete(roomId);
    this.roomsMemory.delete(roomId);

    console.log(`🗑️ [Memory] 방 삭제 완료: ${roomId}`);
  }


addOrUpdateUser(userId: string, userInfo: { nickname: string; profileColor: string }) {
  this.usersMemory.set(userId, {
    userId,
    nickname: userInfo.nickname,
    profileColor: userInfo.profileColor,
    createdAt: new Date(),  // ✅ 필수 필드
  });
  console.log(`💾 [Memory] User added/updated: ${userInfo.nickname} (${userId})`);
}

  
  // 🆕 방 참여자 추가
  addParticipantToRoom(roomId: string, userId: string) {
    const user = this.usersMemory.get(userId);
    const participants = this.roomParticipantsMemory.get(roomId);
    
    if (!participants || !user) {
        console.warn(`[Memory] 참여자 추가 실패: Room(${roomId}) -- ${participants}or User(${userId}) --${user}not found`);
        return;
    }

    // 이미 있는지 확인
    const existingIdx = participants.findIndex(p => p.userId === userId);
    const newParticipant: ParticipantInfo = {
        userId,
        nickname: user.nickname,
        profileColor: user.profileColor,
        role: 'participant',
        notificationEnabled: true,
        isMuted: false,
        joinedAt: new Date().toISOString(),
        leftAt: null,
    };

    if (existingIdx !== -1) {
        participants[existingIdx] = newParticipant; // 업데이트
    } else {
        participants.push(newParticipant); // 추가
    }
    this.roomParticipantsMemory.set(roomId, participants);

    // userRooms 업데이트
    const userRooms = this.userRoomsMemory.get(userId) || [];
    if (!userRooms.includes(roomId)) {
        userRooms.push(roomId);
        this.userRoomsMemory.set(userId, userRooms);
    }
    console.log(`💾 [Memory] 유저 입장: ${user.nickname} -> 방 ${roomId}`);
  }

  // 🆕 방 참여자 퇴장
  removeParticipantFromRoom(roomId: string, userId: string): number {
    // 1. 참여자 목록에서 제거
    const participants = this.roomParticipantsMemory.get(roomId) || [];
    const updatedParticipants = participants.filter(p => p.userId !== userId);
    this.roomParticipantsMemory.set(roomId, updatedParticipants);

    // 2. 유저 방 목록에서 제거
    const userRooms = this.userRoomsMemory.get(userId) || [];
    const updatedUserRooms = userRooms.filter(id => id !== roomId);
    this.userRoomsMemory.set(userId, updatedUserRooms);

    console.log(`💾 [Memory] 유저 퇴장: ${userId} (남은 인원: ${updatedParticipants.length})`);
    return updatedParticipants.length;
  }

  // === 조회 메서드들 ===

  getRoomsByObjectId(objectId: string) {
    const roomIds = this.objectRoomsMemory.get(objectId) || [];
    return roomIds.map(roomId => ({
      ...this.roomsMemory.get(roomId),
      participantCount: this.roomParticipantsMemory.get(roomId)?.length || 0,
    }));
  }

  getRoom(roomId: string) {
    return this.roomsMemory.get(roomId);
  }

  getParticipants(roomId: string) {
    return this.roomParticipantsMemory.get(roomId) || [];
  }

  getUserRooms(userId: string) {
    const roomIds = this.userRoomsMemory.get(userId) || [];
    return roomIds.map(roomId => ({
      ...this.roomsMemory.get(roomId),
      participantCount: this.roomParticipantsMemory.get(roomId)?.length || 0,
    }));
  }

  getAllPublicRooms() {
    return Array.from(this.roomsMemory.values())
      .filter(room => room.isPublic)
      .map(room => ({
        ...room,
        participantCount: this.roomParticipantsMemory.get(room.roomId)?.length || 0,
      }));
  }

 

public async manualRefresh() {
    console.log('🔄 [Recovery] 수동 상태 복원 요청됨...');
    await this.recoverServerState(); // 내부의 private 메서드 호출
  }

  // ✅ 3. Signal 서버의 reportStatus가 가져다 쓸 통계 메서드들
  // roomService.getRoomIds().length를 대체할 용도
  public getTotalRoomCount(): number {
    return this.roomsMemory.size;
  }

  // 전체 유저 수 혹은 접속자 수 통계용
  public getTotalUserCount(): number {
    return this.usersMemory.size;
  }

  // 특정 유저 정보 조회 (기존에 이미 만드신 것)
  public getUser(userId: string) {
    return this.usersMemory.get(userId);
  }



}