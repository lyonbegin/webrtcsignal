import { Module } from '@nestjs/common';
import { RoomsController } from './rooms.controller';
import { RoomsService } from './rooms.service';
import { RecoveryService } from '../recovery/recovery.service'; // 🆕 추가
@Module({
  controllers: [RoomsController],
  providers: [RoomsService, RecoveryService],
  exports: [RoomsService],
})
export class RoomsModule {}