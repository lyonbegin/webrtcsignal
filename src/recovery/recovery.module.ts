import { Module } from '@nestjs/common';
import { RecoveryService } from './recovery.service';

@Module({
  
  providers: [RecoveryService],
  exports: [RecoveryService], // 👈 [핵심] 다른 모듈에서 쓸 수 있게 내보내기
})
export class RecoveryModule {}