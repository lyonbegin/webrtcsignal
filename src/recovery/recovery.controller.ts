// 📁 src/recovery/recovery.controller.ts
import { Controller, Get, Post ,Query, Param, HttpException, HttpStatus } from '@nestjs/common';
import { RecoveryService } from './recovery.service';

@Controller('recovery')
export class RecoveryController {
  constructor(private readonly recoveryService: RecoveryService) {}


// 1. 기존: 특정 오브젝트의 방 목록 조회
  @Get('rooms')
  async getRoomsByObjectId(@Query('objectId') objectId: string) {
    console.log('📥 [RecoveryController] 방 목록 요청, objectId:', objectId);
    
    if (!objectId) {
      throw new HttpException('objectId가 필요합니다', HttpStatus.BAD_REQUEST);
    }

    try {
      const rooms = this.recoveryService.getRoomsByObjectId(objectId);
      return {
        success: true,
        objectId,
        count: rooms.length,
        rooms,
      };
    } catch (error) {
      console.error('❌ [RecoveryController] 방 목록 조회 실패:', error);
      throw new HttpException('방 목록 조회 실패', HttpStatus.INTERNAL_SERVER_ERROR);
    }
  }

  // 2. 🆕 추가: 서버 통합 상태 및 통계 확인 (Redis 보고용 데이터 미리보기)
  @Get('stats')
  async getServerStats() {
    try {
      return {
        success: true,
        timestamp: Date.now(),
        data: {
          rooms: this.recoveryService.getTotalRoomCount(),
          users: this.recoveryService.getTotalUserCount(),
          cpu: 0,
          status: 'healthy',
          memoryUsage: process.memoryUsage().rss, // 실제 메모리 점유량
        }
      };
    } catch (error) {
      throw new HttpException('통계 조회 실패', HttpStatus.INTERNAL_SERVER_ERROR);
    }
  }

  // 3. 🆕 추가: 수동 DB -> 메모리 복구 실행 (Refresh)
  @Post('refresh')
  async manualRefresh() {
    try {
      console.log('🚀 [RecoveryController] 수동 상태 복원 시작...');
      await this.recoveryService.manualRefresh();
      return {
        success: true,
        message: 'Server state has been re-synchronized from DB',
        timestamp: Date.now()
      };
    } catch (error) {
      console.error('❌ [RecoveryController] 수동 복원 실패:', error);
      throw new HttpException('서버 상태 복원 실패', HttpStatus.INTERNAL_SERVER_ERROR);
    }
  }
//   @Get('rooms/all')
//   async getAllRooms() {
//     console.log('📥 [RecoveryController] 전체 방 목록 요청');
    
//     try {
//       const rooms = this.recoveryService.getAllRooms();
//       console.log(`✅ [RecoveryController] 전체 방 ${rooms.length}개 조회 완료`);
//       return {
//         success: true,
//         count: rooms.length,
//         rooms,
//       };
//     } catch (error) {
//       console.error('❌ [RecoveryController] 전체 방 목록 조회 실패:', error);
//       throw new HttpException('방 목록 조회 실패', HttpStatus.INTERNAL_SERVER_ERROR);
//     }
//   }

//   @Get('rooms/:roomId')
//   async getRoomDetail(@Param('roomId') roomId: string) {
//     console.log('📥 [RecoveryController] 방 상세 정보 요청, roomId:', roomId);
    
//     try {
//       const room = this.recoveryService.getRoomDetail(roomId);
      
//       if (!room) {
//         throw new HttpException('방을 찾을 수 없습니다', HttpStatus.NOT_FOUND);
//       }

//       console.log('✅ [RecoveryController] 방 상세 정보 조회 완료');
//       return {
//         success: true,
//         room,
//       };
//     } catch (error) {
//       console.error('❌ [RecoveryController] 방 상세 정보 조회 실패:', error);
//       throw new HttpException(
//         error.message || '방 정보 조회 실패',
//         error.status || HttpStatus.INTERNAL_SERVER_ERROR
//       );
//     }
//   }

  @Get('rooms/:roomId/participants')
  async getRoomParticipants(@Param('roomId') roomId: string) {
    console.log('📥 [RecoveryController] 참가자 목록 요청, roomId:', roomId);
    
    try {
      // ✅ 기존 getParticipants 메서드 사용
      const participants = this.recoveryService.getParticipants(roomId);
      console.log(`✅ [RecoveryController] 참가자 ${participants.length}명 조회 완료`);
      return {
        success: true,
        roomId,
        count: participants.length,
        participants,
      };
    } catch (error) {
      console.error('❌ [RecoveryController] 참가자 목록 조회 실패:', error);
      throw new HttpException('참가자 목록 조회 실패', HttpStatus.INTERNAL_SERVER_ERROR);
    }
  }
@Post('refresh')
  async refresh() {
    // 서비스에 새로 만든 public manualRefresh 호출
    await this.recoveryService.manualRefresh();
    return { success: true, message: "DB 데이터가 메모리에 다시 로드되었습니다." };
  }

  @Get('stats')
  async stats() {
    return {
      rooms: this.recoveryService.getTotalRoomCount(),
      users: this.recoveryService.getTotalUserCount()
    };
  }
//   @Get('stats')
//   async getMemoryStats() {
//     console.log('📥 [RecoveryController] 메모리 통계 요청');
    
//     try {
//       const stats = this.recoveryService.getMemoryStats();
//       console.log('✅ [RecoveryController] 메모리 통계 조회 완료');
//       return {
//         success: true,
//         stats,
//       };
//     } catch (error) {
//       console.error('❌ [RecoveryController] 메모리 통계 조회 실패:', error);
//       throw new HttpException('통계 조회 실패', HttpStatus.INTERNAL_SERVER_ERROR);
//     }
//   }
}