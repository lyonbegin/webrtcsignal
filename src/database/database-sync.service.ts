// src/database/database-sync.service.ts
import { Injectable } from '@nestjs/common';
import { Pool } from 'pg';




@Injectable()
export class DatabaseSyncService {
  private pool: Pool;

  // constructor() {
  //   // 🔥 기존 PostgreSQL 설정 재사용 (AuthService와 동일하게 설정)
  //   this.pool = new Pool({
  //     host: '127.0.0.1',
  //     port: 5432,
  //     database: 'ens_db',
  //     user: 'postgres',
  //     password: '1234',
  //   });
  // }


  constructor() {
  this.pool = new Pool({
    connectionString: process.env.DATABASE_URL || 'postgresql://postgres:1234@127.0.0.1:5432/ens_db',
    ssl: process.env.DATABASE_URL ? { rejectUnauthorized: false } : false,
  });
}

  // 🚀 사용자 세션 등록
  async registerUserSession(
    userId: string,
    socketId: string,
    metadata: {
      userAgent?: string;
      ipAddress?: string;
    } = {}
  ): Promise<void> {
    const client = await this.pool.connect();
    
    try {
      await client.query('BEGIN');

      // 1. 기존 활성 세션들 비활성화 (같은 사용자의 다른 소켓)
      await client.query(`
        UPDATE user_sessions 
        SET disconnected_at = NOW(), connection_status = 'disconnected'
        WHERE user_id = $1 AND disconnected_at IS NULL AND socket_id != $2
      `, [userId, socketId]);

      // 2. 새 세션 등록
      await client.query(`
        INSERT INTO user_sessions (user_id, socket_id, user_agent, ip_address)
        VALUES ($1, $2, $3, $4)
        ON CONFLICT (socket_id) DO UPDATE SET
          connected_at = NOW(),
          last_activity = NOW(),
          connection_status = 'connected'
      `, [userId, socketId, metadata.userAgent, metadata.ipAddress]);

      // 3. users 테이블의 현재 연결 상태 업데이트
      await client.query(`
        UPDATE users 
        SET current_socket_id = $2, 
            last_connected_at = NOW(),
            connection_status = 'online'
        WHERE user_id = $1
      `, [userId, socketId]);

      // 4. 연결 로그 기록
      await this.logConnectionEvent(client, userId, socketId, 'register', {
        userAgent: metadata.userAgent,
        ipAddress: metadata.ipAddress,
      });

      await client.query('COMMIT');
      console.log(`[DB_SYNC] User session registered: ${userId} -> ${socketId}`);

    } catch (error) {
      await client.query('ROLLBACK');
      console.error(`[DB_SYNC_ERROR] Failed to register user session:`, error);
      throw error;
    } finally {
      client.release();
    }
  }

  // 🚀 방 참여 세션 등록
  async registerRoomSession(
    userId: string,
    roomId: string,
    socketId: string,
    role: 'host' | 'participant' = 'participant'
  ): Promise<void> {
    const client = await this.pool.connect();
    
    try {
      await client.query('BEGIN');

      // 1. 기존 활성 세션 종료 (같은 사용자가 같은 방에 중복 참여 방지)
      await client.query(`
        UPDATE room_participant_sessions 
        SET left_at = NOW(), is_active = FALSE
        WHERE room_id = $1 AND user_id = $2 AND is_active = TRUE AND socket_id != $3
      `, [roomId, userId, socketId]);

      // 2. 새 참여 세션 등록
      await client.query(`
        INSERT INTO room_participant_sessions (room_id, user_id, socket_id, role)
        VALUES ($1, $2, $3, $4)
      `, [roomId, userId, socketId, role]);

      // 3. 방의 참여자 수 업데이트
      const { rows } = await client.query(`
        SELECT COUNT(*) as count 
        FROM room_participant_sessions 
        WHERE room_id = $1 AND is_active = TRUE
      `, [roomId]);

      await client.query(`
        UPDATE rooms 
        SET current_participant_count = $2, last_activity_at = NOW()
        WHERE room_id = $1
      `, [roomId, parseInt(rows[0].count)]);

      // 4. 연결 로그 기록
      await this.logConnectionEvent(client, userId, socketId, 'join_room', { roomId, role });

      await client.query('COMMIT');
      console.log(`[DB_SYNC] Room session registered: ${userId} joined ${roomId}`);

    } catch (error) {
      await client.query('ROLLBACK');
      console.error(`[DB_SYNC_ERROR] Failed to register room session:`, error);
      throw error;
    } finally {
      client.release();
    }
  }

  // 🚀 MediaSoup 리소스 추적
  async trackMediaSoupResource(
    userId: string,
    roomId: string,
    socketId: string,
    resourceType: string,
    mediasoupId: string,
    metadata: any = {},
    appData: any = {}
  ): Promise<void> {
    try {
      await this.pool.query(`
        INSERT INTO mediasoup_resources 
        (user_id, room_id, socket_id, resource_type, mediasoup_id, resource_metadata, app_data)
        VALUES ($1, $2, $3, $4, $5, $6, $7)
      `, [userId, roomId, socketId, resourceType, mediasoupId, JSON.stringify(metadata), JSON.stringify(appData)]);

      // 방 참여 세션의 리소스 목록도 업데이트
      await this.updateSessionResources(userId, roomId, socketId, resourceType, mediasoupId, 'add');

      console.log(`[DB_SYNC] MediaSoup resource tracked: ${resourceType}:${mediasoupId} for ${userId}`);

    } catch (error) {
      console.error(`[DB_SYNC_ERROR] Failed to track MediaSoup resource:`, error);
    }
  }

  // 🚀 사용자 연결 해제
  async disconnectUser(userId: string, socketId: string, reason?: string): Promise<void> {
    const client = await this.pool.connect();
    
    try {
      await client.query('BEGIN');

      // 1. 사용자 세션 종료
      await client.query(`
        UPDATE user_sessions 
        SET disconnected_at = NOW(), connection_status = 'disconnected'
        WHERE user_id = $1 AND socket_id = $2 AND disconnected_at IS NULL
      `, [userId, socketId]);

      // 2. 모든 방 참여 세션 종료
      await client.query(`
        UPDATE room_participant_sessions 
        SET left_at = NOW(), is_active = FALSE, disconnection_reason = $3
        WHERE user_id = $1 AND socket_id = $2 AND is_active = TRUE
      `, [userId, socketId, reason]);

      // 3. 모든 MediaSoup 리소스 비활성화
      await client.query(`
        UPDATE mediasoup_resources 
        SET closed_at = NOW(), is_active = FALSE
        WHERE user_id = $1 AND socket_id = $2 AND is_active = TRUE
      `, [userId, socketId]);

      // 4. users 테이블 연결 상태 업데이트
      await client.query(`
        UPDATE users 
        SET connection_status = 'offline', current_socket_id = NULL
        WHERE user_id = $1
      `, [userId]);

      // 5. 각 방의 참여자 수 재계산
      const { rows: affectedRooms } = await client.query(`
        SELECT DISTINCT room_id 
        FROM room_participant_sessions 
        WHERE user_id = $1 AND socket_id = $2
      `, [userId, socketId]);

      for (const room of affectedRooms) {
        const { rows } = await client.query(`
          SELECT COUNT(*) as count 
          FROM room_participant_sessions 
          WHERE room_id = $1 AND is_active = TRUE
        `, [room.room_id]);

        await client.query(`
          UPDATE rooms 
          SET current_participant_count = $2, last_activity_at = NOW()
          WHERE room_id = $1
        `, [room.room_id, parseInt(rows[0].count)]);
      }

      // 6. 연결 로그 기록
      await this.logConnectionEvent(client, userId, socketId, 'disconnect', { reason });

      await client.query('COMMIT');
      console.log(`[DB_SYNC] User disconnected: ${userId} (${socketId})`);

    } catch (error) {
      await client.query('ROLLBACK');
      console.error(`[DB_SYNC_ERROR] Failed to disconnect user:`, error);
      throw error;
    } finally {
      client.release();
    }
  }

  // 🔍 조회 메서드들
  async getActiveUserSessions(userId: string): Promise<any[]> {
    const { rows } = await this.pool.query(`
      SELECT * FROM user_sessions 
      WHERE user_id = $1 AND disconnected_at IS NULL 
      ORDER BY connected_at DESC
    `, [userId]);
    return rows;
  }

  async getUserRoomSessions(userId: string): Promise<any[]> {
    const { rows } = await this.pool.query(`
      SELECT rps.*, r.room_name, r.content_title 
      FROM room_participant_sessions rps
      JOIN rooms r ON rps.room_id = r.room_id
      WHERE rps.user_id = $1 AND rps.is_active = TRUE
      ORDER BY rps.joined_at DESC
    `, [userId]);
    return rows;
  }

  async getMediaSoupResources(userId: string, roomId?: string): Promise<any[]> {
    let query = `
      SELECT * FROM mediasoup_resources 
      WHERE user_id = $1 AND is_active = TRUE
    `;
    const params = [userId];

    if (roomId) {
      query += ` AND room_id = $2`;
      params.push(roomId);
    }

    query += ` ORDER BY created_at DESC`;

    const { rows } = await this.pool.query(query, params);
    return rows;
  }

  // 🔧 헬퍼 메서드들 (private)
  private async logConnectionEvent(
    client: any,
    userId: string,
    socketId: string,
    eventType: string,
    eventData: any = {}
  ): Promise<void> {
    await client.query(`
      INSERT INTO connection_logs (user_id, socket_id, event_type, event_data)
      VALUES ($1, $2, $3, $4)
    `, [userId, socketId, eventType, JSON.stringify(eventData)]);
  }

  private async updateSessionResources(
    userId: string,
    roomId: string,
    socketId: string,
    resourceType: string,
    resourceId: string,
    action: 'add' | 'remove'
  ): Promise<void> {
    const resourceField = `${resourceType}s`; // transport -> transports
    
    try {
      if (action === 'add') {
        await this.pool.query(`
          UPDATE room_participant_sessions 
          SET mediasoup_resources = COALESCE(mediasoup_resources, '{}') || 
              jsonb_build_object($4, COALESCE(mediasoup_resources->$4, '[]'::jsonb) || $5::jsonb)
          WHERE user_id = $1 AND room_id = $2 AND socket_id = $3 AND is_active = TRUE
        `, [userId, roomId, socketId, resourceField, JSON.stringify([resourceId])]);
      } else {
        await this.pool.query(`
          UPDATE room_participant_sessions 
          SET mediasoup_resources = mediasoup_resources || 
              jsonb_build_object($4, (mediasoup_resources->$4) - $5)
          WHERE user_id = $1 AND room_id = $2 AND socket_id = $3 AND is_active = TRUE
        `, [userId, roomId, socketId, resourceField, resourceId]);
      }
    } catch (error) {
      console.error(`[DB_SYNC_ERROR] Failed to update session resources:`, error);
    }
  }

  // 🧹 정리용 메서드 (cron job에서 사용 가능)
  async cleanupOldSessions(): Promise<void> {
    try {
      // 24시간 이상 된 연결 해제 세션 정리
      await this.pool.query(`
        DELETE FROM user_sessions 
        WHERE disconnected_at IS NOT NULL 
        AND disconnected_at < NOW() - INTERVAL '24 hours'
      `);

      // 7일 이상 된 연결 로그 정리
      await this.pool.query(`
        DELETE FROM connection_logs 
        WHERE occurred_at < NOW() - INTERVAL '7 days'
      `);

      console.log('[DB_SYNC] Old sessions and logs cleaned up');
    } catch (error) {
      console.error('[DB_SYNC_ERROR] Failed to cleanup old sessions:', error);
    }
  }



}