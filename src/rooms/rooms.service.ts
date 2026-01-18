import { Injectable, BadRequestException, NotFoundException } from '@nestjs/common';
import { Pool } from 'pg';
import { CreateRoomDto } from './dto/create-room.dto';
import { RecoveryService } from '../recovery/recovery.service';

@Injectable()
export class RoomsService {
  private pool: Pool;

  constructor(
    private recoveryService: RecoveryService,
  ) {
    // ✅ 환경 변수 사용
    this.pool = new Pool({
      connectionString: process.env.DATABASE_URL || 'postgresql://postgres:1234@127.0.0.1:5432/ens_db',
    });

    console.log('✅ [RoomsService] Initialized');
  }

  /**
   * 방 생성
   */
  async createRoom(createRoomDto: CreateRoomDto) {
     const { roomId, content, botType, roomName, hostUserId, isPublic, maxParticipants } = createRoomDto;
    const client = await this.pool.connect();

    try {
      await client.query('BEGIN');

      let objectId: string;

      // 1. object 생성 또는 재사용
      if (content.url) {
        // URL이 있으면 기존 object 찾기
        const existingObjectQuery = `
          SELECT object_id FROM objects 
          WHERE content_url = $1 
          LIMIT 1
        `;
        const existingResult = await client.query(existingObjectQuery, [content.url]);

        if (existingResult.rows.length > 0) {
          objectId = existingResult.rows[0].object_id;
          console.log('♻️ [RoomsService] 기존 콘텐츠 재사용:', objectId);
        } else {
          const insertObjectQuery = `
            INSERT INTO objects (content_type, content_url, title, keyword, thumbnail_url)
            VALUES ($1, $2, $3, $4, $5)
            RETURNING object_id
          `;
          const objectResult = await client.query(insertObjectQuery, [
            content.type,
            content.url,
            content.title.substring(0, 500),
            content.keyword || null,
            content.thumbnail || null,
          ]);
          objectId = objectResult.rows[0].object_id;
          console.log('🆕 [RoomsService] 새 콘텐츠 생성:', objectId);
        }
      } else {
        // URL 없으면 무조건 새로 생성
        const insertObjectQuery = `
          INSERT INTO objects (content_type, content_url, title, keyword, thumbnail_url)
          VALUES ($1, $2, $3, $4, $5)
          RETURNING object_id
        `;
        const objectResult = await client.query(insertObjectQuery, [
          content.type,
          null,
          content.title.substring(0, 500),
          content.keyword || null,
          content.thumbnail || null,
        ]);
        objectId = objectResult.rows[0].object_id;
        console.log('🆕 [RoomsService] 새 콘텐츠 생성 (URL 없음):', objectId);
      }

      // 2. bot 생성 또는 재사용
      let botId: string;

      const existingBotQuery = `
        SELECT bot_id FROM bots WHERE bot_type = $1
      `;
      const botResult = await client.query(existingBotQuery, [botType]);

      if (botResult.rows.length > 0) {
        botId = botResult.rows[0].bot_id;
        console.log('♻️ [RoomsService] 기존 봇 재사용:', botType);
      } else {
        const insertBotQuery = `
          INSERT INTO bots (bot_type, description)
          VALUES ($1, $2)
          RETURNING bot_id
        `;
        const newBotResult = await client.query(insertBotQuery, [
          botType,
          `${botType} - 자동 생성된 AI 직원`,
        ]);
        botId = newBotResult.rows[0].bot_id;
        console.log('🆕 [RoomsService] 새 봇 생성:', botType);
      }

      // 3. 방 이름 자동 생성
      const finalRoomName = roomName || `${content.keyword || content.title} - ${botType}`;

      // 4. room 생성
      const insertRoomQuery = `
            INSERT INTO rooms (
                room_id,     -- ⭐ 추가!
                room_name, 
                object_id, 
                bot_id,
                bot_type,
                host_user_id, 
                is_public, 
                max_participants
            )
            VALUES ($1, $2, $3, $4, $5, $6, $7, $8)
            RETURNING room_id, room_name, bot_type, is_public, max_participants, created_at
        `;

      const roomResult = await client.query(insertRoomQuery, [
            roomId,  // ⭐ roomId가 있으면 사용, 없으면 UUID 생성
            finalRoomName,
            objectId,
            botId,
            botType,
            hostUserId,
            isPublic !== undefined ? isPublic : true,
            maxParticipants || 50,
        ]);
      const newRoom = roomResult.rows[0];

      await client.query('COMMIT');

      console.log('✅ [RoomsService] 방 생성 완료:', newRoom);

      this.recoveryService.addRoomToMemory({
  roomId: newRoom.room_id,
  objectId: objectId,
  roomName: newRoom.room_name,
  botType: newRoom.bot_type,
  hostUserId: hostUserId,
  isPublic: newRoom.is_public,
  maxParticipants: newRoom.max_participants,
  contentType: content.type,
  thumbnail: content.thumbnail,
  contentTitle: content.title,
  keyword: content.keyword,
  createdAt: newRoom.created_at,
});

      return {
        success: true,
        room: {
          roomId: newRoom.room_id,
          roomName: newRoom.room_name,
          botType: newRoom.bot_type,
          isPublic: newRoom.is_public,
          maxParticipants: newRoom.max_participants,
          createdAt: newRoom.created_at,
          content: {
            objectId: objectId,
            type: content.type,
            title: content.title,
            keyword: content.keyword,
          },
        },
      };
    } catch (error) {
      await client.query('ROLLBACK');
      console.error('❌ [RoomsService] 방 생성 실패:', error);
      throw new BadRequestException('방 생성에 실패했습니다');
    } finally {
      client.release();
    }
  }

  /**
   * objectId로 방 목록 조회
   */
  async getRoomsByObjectId(objectId: string) {
    try {
      const rooms = this.recoveryService.getRoomsByObjectId(objectId);
      
       console.log(`📋 [RoomsService] objectId ${objectId}: ${rooms.length}개 방`);
      
      return {
        success: true,
        rooms: rooms,
      };
    } catch (error) {
      console.error('❌ [RoomsService] 방 조회 실패:', error);
      throw error;
    }
  }

  /**
   * 공개 방 목록 조회
   */
  async getPublicRooms() {
    try {
      const publicRooms = this.recoveryService.getAllPublicRooms();
      
      // console.log(`📋 [RoomsService] 공개 방 ${publicRooms.length}개 조회`);

      return {
        success: true,
        rooms: publicRooms,
      };
    } catch (error) {
      console.error('❌ [RoomsService] 공개 방 조회 실패:', error);
      throw error;
    }
  }
/**
 * 방 참여
 */
async joinRoom({ roomId, userId }: { roomId: string; userId: string }) {
    const client = await this.pool.connect();
    
    try {
        await client.query('BEGIN');
        
        // 1. 방 존재 확인
        const roomCheck = await client.query(
            'SELECT room_id FROM rooms WHERE room_id = $1',
            [roomId]
        );
        
        if (roomCheck.rows.length === 0) {
            throw new NotFoundException('방을 찾을 수 없습니다');
        }
        
        // 2. room_participants 추가 (중복 시 재입장 처리)
        const query = `
            INSERT INTO room_participants (room_id, user_id, role)
            VALUES ($1, $2, 'participant')
            ON CONFLICT (room_id, user_id) 
            DO UPDATE SET left_at = NULL, joined_at = NOW()
            RETURNING *
        `;
        
        const result = await client.query(query, [roomId, userId]);
        
        await client.query('COMMIT');

        
        
        // 3. 메모리 업데이트
        // this.recoveryService.addParticipantToRoom(roomId, userId);
        
        // console.log('✅ [RoomsService] 방 참여 완료:', result.rows[0]);
        
        return {
            success: true,
            participant: result.rows[0],
        };
        
    } catch (error) {
        await client.query('ROLLBACK');
        console.error('❌ [RoomsService] 방 참여 실패:', error);
        throw error;
    } finally {
        client.release();
    }
}
  /**
   * 특정 방 조회
   */
  async getRoomById(roomId: string) {
    try {
      const room = this.recoveryService.getRoom(roomId);

      if (!room) {
        throw new NotFoundException('방을 찾을 수 없습니다');
      }

      const participants = this.recoveryService.getParticipants(roomId);

      return {
        success: true,
        room: {
          ...room,
          participants: participants,
        },
      };
    } catch (error) {
      console.error('❌ [RoomsService] 방 조회 실패:', error);
      throw error;
    }
  }




  
}