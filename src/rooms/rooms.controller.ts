import { Controller, Post, Get, Body, Param, HttpCode, HttpStatus, Query, HttpException } from '@nestjs/common';
import { RoomsService } from './rooms.service';
import { CreateRoomDto } from './dto/create-room.dto';
import { RecoveryService } from '../recovery/recovery.service';

@Controller('rooms')
export class RoomsController {
  constructor(
    private readonly roomsService: RoomsService,
    private readonly recoveryService: RecoveryService
  ) {}

  /**
   * POST /api/rooms
   * 방 생성
   */
  @Post()
  @HttpCode(HttpStatus.CREATED)
  async createRoom(@Body() createRoomDto: CreateRoomDto) {
    console.log('📥 [RoomsController] 방 생성 요청:', createRoomDto);
    return await this.roomsService.createRoom(createRoomDto);
  }

  /**
   * POST /api/rooms/join
   * 방 참여
   */
  @Post('join')
  async joinRoom(@Body() body: { roomId: string; userId: string }) {
    console.log('📥 [RoomsController] 방 참여 요청:', body);
    return await this.roomsService.joinRoom(body);
  }

  /**
   * GET /api/rooms/by-object/:objectId
   * objectId로 방 목록 조회
   */
  @Get('by-object/:objectId')
  getRoomsByObjectId(@Param('objectId') objectId: string) {
    console.log('📥 [RoomsController] objectId로 방 목록 요청:', objectId);
    
    try {
      const rooms = this.recoveryService.getRoomsByObjectId(objectId);
      console.log(`✅ [RoomsController] 방 ${rooms.length}개 조회 완료`);
      
      return {
        success: true,
        objectId,
        count: rooms.length,
        rooms,
      };
    } catch (error) {
      console.error('❌ [RoomsController] 방 목록 조회 실패:', error);
      throw new HttpException('방 목록 조회 실패', HttpStatus.INTERNAL_SERVER_ERROR);
    }
  }

  /**
   * GET /api/rooms
   * 공개 방 목록
   */
  @Get()
  async getRooms() {
    console.log('📥 [RoomsController] 공개 방 목록 요청');
    return await this.roomsService.getPublicRooms();
  }

  /**
   * GET /api/rooms/:roomId
   * 특정 방 조회
   */
  @Get(':roomId')
  async getRoom(@Param('roomId') roomId: string) {
    console.log('📥 [RoomsController] 방 조회:', roomId);
    return await this.roomsService.getRoomById(roomId);
  }
}