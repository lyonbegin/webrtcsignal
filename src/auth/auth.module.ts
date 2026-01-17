import { Module } from '@nestjs/common';
import { AuthController } from './auth.controller';
import { AuthService } from './auth.service';
import { RecoveryService } from '../recovery/recovery.service';

@Module({
  controllers: [AuthController],
  providers: [AuthService, RecoveryService],
  exports: [AuthService],
})
export class AuthModule {}