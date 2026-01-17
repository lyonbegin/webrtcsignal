import { Injectable, OnModuleInit } from '@nestjs/common';
import { Pool } from 'pg';

@Injectable()
export class RecoveryService implements OnModuleInit {
  private pool: Pool;
  
  // 🆕 5가지 메모리 구조
  private roomsMemory = new Map<string, any>();              // roomId → room 정보
  private objectRoomsMemory = new Map<string, string[]>();   // objectId → roomId[]
  private roomParticipantsMemory = new Map<string, any[]>(); // roomId → participants[]
  private userRoomsMemory = new Map<string, string[]>();     // userId → roomId[]
  private usersMemory = new Map<string, any>();              // userId → user 정보

  constructor() {
    this.pool = new Pool({
      host: '127.0.0.1',
      port: 5432,
      database: 'ens_db',
      user: 'postgres',
      password: '1234',
    });
  }

  async onModuleInit() {
    console.log('');
    console.log('━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━');
    console.log('🔄 [Recovery] 서버 상태 복원 시작...');
    console.log('━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━');
    
    await this.recoverServerState();
    
    console.log('━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━');
    console.log('✅ [Recovery] 서버 준비 완료!');
    console.log('━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━');
    console.log('');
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
      
      console.log(`👥 [Recovery] ${usersResult.rows.length}명 유저 발견`);

      // 1. 모든 방 조회
      const roomsQuery = `
        SELECT 
          r.room_id,
          r.object_id,
          r.room_name,
          r.bot_type,
          r.host_user_id,
          r.is_public,
          r.max_participants,
          r.created_at,
          o.content_type,
          o.thumbnail_url,
          o.title as content_title,
          o.keyword
        FROM rooms r
        JOIN objects o ON r.object_id = o.object_id
        ORDER BY r.created_at DESC
      `;
      
      const roomsResult = await this.pool.query(roomsQuery);
      
      console.log(`📦 [Recovery] ${roomsResult.rows.length}개 방 발견`);

      // 2. 방 정보 저장 + objectId별 그룹화
      for (const room of roomsResult.rows) {
        // 2-1. 방 정보 저장
        this.roomsMemory.set(room.room_id, {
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
        });

        // 2-2. objectId → roomId 매핑
        if (!this.objectRoomsMemory.has(room.object_id)) {
          this.objectRoomsMemory.set(room.object_id, []);
        }
        this.objectRoomsMemory.get(room.object_id)!.push(room.room_id);

        // 2-3. 방 참여자 조회
        const participantsQuery = `
          SELECT 
            rp.user_id,
            u.nickname,
            rp.role,
            rp.notification_enabled,
            rp.is_muted,
            rp.joined_at
          FROM room_participants rp
          JOIN users u ON rp.user_id = u.user_id
          WHERE rp.room_id = $1 AND rp.left_at IS NULL
          ORDER BY rp.joined_at
        `;
        
        const participantsResult = await this.pool.query(participantsQuery, [room.room_id]);
        const participants = participantsResult.rows.map(p => ({
          userId: p.user_id,
          nickname: p.nickname,
          role: p.role,
          notificationEnabled: p.notification_enabled,
          isMuted: p.is_muted,
          joinedAt: p.joined_at,
        }));

        // 2-4. roomId → participants 저장
        this.roomParticipantsMemory.set(room.room_id, participants);

        // 2-5. userId → roomId 매핑
        for (const participant of participants) {
          if (this.userRoomsMemory.has(participant.userId)) {
            this.userRoomsMemory.get(participant.userId)!.push(room.room_id);
          }
        }

        console.log(`  🏠 ${room.room_name}`);
        console.log(`     👥 ${participants.length}명: ${participants.map(p => p.nickname).join(', ')}`);
      }

      console.log('');
      console.log(`📊 [Recovery] 메모리 상태:`);
      console.log(`   - 유저: ${this.usersMemory.size}명`);
      console.log(`   - 방: ${this.roomsMemory.size}개`);
      console.log(`   - 영상(object): ${this.objectRoomsMemory.size}개`);
      console.log(`   - 총 참여자: ${Array.from(this.roomParticipantsMemory.values()).reduce((sum, p) => sum + p.length, 0)}명`);

    } catch (error) {
      console.error('❌ [Recovery] 복원 실패:', error);
    }
  }

  // ━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
  // 🆕 조회 메서드들
  // ━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━

  // objectId로 방 목록 조회 (🔥 핵심!)
  getRoomsByObjectId(objectId: string) {
    const roomIds = this.objectRoomsMemory.get(objectId) || [];
    return roomIds.map(roomId => ({
      ...this.roomsMemory.get(roomId),
      participantCount: this.roomParticipantsMemory.get(roomId)?.length || 0,
    }));
  }

  // 특정 방 정보 조회
  getRoom(roomId: string) {
    return this.roomsMemory.get(roomId);
  }

  // 방의 참여자 목록
  getParticipants(roomId: string) {
    return this.roomParticipantsMemory.get(roomId) || [];
  }

  // 유저가 참여한 방 목록
  getUserRooms(userId: string) {
    const roomIds = this.userRoomsMemory.get(userId) || [];
    return roomIds.map(roomId => ({
      ...this.roomsMemory.get(roomId),
      participantCount: this.roomParticipantsMemory.get(roomId)?.length || 0,
    }));
  }

  // 모든 공개 방
  getAllPublicRooms() {
    const allRooms = Array.from(this.roomsMemory.values());
    return allRooms
      .filter(room => room.isPublic)
      .map(room => ({
        ...room,
        participantCount: this.roomParticipantsMemory.get(room.roomId)?.length || 0,
      }));
  }

  // 유저 정보 조회
  getUser(userId: string) {
    return this.usersMemory.get(userId);
  }

// 🆕 방 생성 시 메모리에 추가
addRoomToMemory(roomData: any) {
  const { roomId, objectId, roomName, botType, hostUserId, isPublic, maxParticipants, contentType, thumbnail, contentTitle, keyword, createdAt } = roomData;

  // 1. roomsMemory에 추가
  this.roomsMemory.set(roomId, {
    roomId,
    objectId,
    roomName,
    botType,
    hostUserId,
    isPublic,
    maxParticipants,
    contentType,
    thumbnail,
    contentTitle,
    keyword,
    createdAt,
  });

  // 2. objectRoomsMemory 업데이트
  if (!this.objectRoomsMemory.has(objectId)) {
    this.objectRoomsMemory.set(objectId, []);
  }
  this.objectRoomsMemory.get(objectId)!.push(roomId);

  // 3. roomParticipantsMemory 초기화 (빈 배열)
  this.roomParticipantsMemory.set(roomId, []);

  console.log(`💾 [Recovery] 메모리에 방 추가: ${roomName} (objectId: ${objectId})`);
}
/**
 * 방에 참여자 추가 (메모리 업데이트)
 */
addParticipantToRoom(roomId: string, userId: string) {
    console.log(`💾 [Recovery] 방 참여자 추가: roomId=${roomId}, userId=${userId}`);
    
    // 1. roomParticipantsMemory 업데이트
    const participants = this.roomParticipantsMemory.get(roomId) || [];
    const user = this.usersMemory.get(userId);
    
    // 이미 참여 중인지 확인
    const existingIndex = participants.findIndex(p => p.userId === userId);
    
    if (existingIndex !== -1) {
        // 이미 있으면 업데이트 (재입장)
        participants[existingIndex] = {
            userId,
            nickname: user?.nickname || 'Unknown',
            profileColor: user?.profileColor || '#808080',
            role: 'participant',
            notificationEnabled: true,
            isMuted: false,
            joinedAt: new Date().toISOString(),
            leftAt: null,
        };
        console.log(`💾 [Recovery] 기존 참여자 재입장 처리: ${userId}`);
    } else {
        // 없으면 추가
        participants.push({
            userId,
            nickname: user?.nickname || 'Unknown',
            profileColor: user?.profileColor || '#808080',
            role: 'participant',
            notificationEnabled: true,
            isMuted: false,
            joinedAt: new Date().toISOString(),
            leftAt: null,
        });
        console.log(`💾 [Recovery] 새 참여자 추가: ${userId}`);
    }
    
    this.roomParticipantsMemory.set(roomId, participants);
    
    // 2. userRoomsMemory 업데이트
    const userRooms = this.userRoomsMemory.get(userId) || [];
    if (!userRooms.includes(roomId)) {
        userRooms.push(roomId);
        this.userRoomsMemory.set(userId, userRooms);
    }
    
    console.log(`✅ [Recovery] 메모리 업데이트 완료. 방 ${roomId} 참여자 수: ${participants.length}`);
}

}