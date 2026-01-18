import { Injectable } from '@nestjs/common';
import { Pool } from 'pg';
import { RecoveryService } from '../recovery/recovery.service';

@Injectable()
export class AuthService {
  private pool: Pool;

  constructor(private recoveryService: RecoveryService) {
    // ✅ Railway와 로컬 모두 지원
    this.pool = new Pool({
      connectionString: process.env.DATABASE_URL || 'postgresql://postgres:1234@127.0.0.1:5432/ens_db',
    });
    
    console.log('[AuthService] DB Connection configured');
  }

  async autoLogin(userId: string) {
    try {
      console.log('🔐 [AuthService] 자동 로그인:', userId);

      // 1. 사용자 정보 조회 (DB)
      const userQuery = `
        SELECT user_id, nickname, profile_color
        FROM users
        WHERE user_id = $1
      `;
      const userResult = await this.pool.query(userQuery, [userId]);

      if (userResult.rows.length === 0) {
        return { success: false, message: '사용자를 찾을 수 없습니다' };
      }

      const user = userResult.rows[0];

      // 2. 메모리에서 내 방 목록 조회
      const myRooms = this.recoveryService.getUserRooms(userId);

      // ✅ 문법 오류 수정 (백틱 → 괄호)
      console.log(`✅ [AuthService] ${user.nickname} - ${myRooms.length}개 방`);

      return {
        success: true,
        user: {
          userId: user.user_id,
          nickname: user.nickname,
          profileColor: user.profile_color,
        },
        myRooms: myRooms,
      };

    } catch (error) {
      console.error('❌ [AuthService] 자동 로그인 실패:', error);
      return { success: false, message: '로그인 실패' };
    }
  }
}