import { Module } from '@nestjs/common';
import { SignalingGateway } from './signaling.gateway';
import { RecoveryModule } from 'src/recovery/recovery.module';
import { MediasoupModule } from '../mediasoup/mediasoup.module';


import { UnifiedSessionService } from '../session/unified-session.service';
import { DatabaseSyncService } from '../database/database-sync.service';

import { DatabaseModule } from '../database/database.module'; // 🆕 추가
// import { MemberSessionService } from '../session/member-session.service';
@Module({
  imports: [MediasoupModule,RecoveryModule,DatabaseModule],
  providers: [SignalingGateway,
     UnifiedSessionService,  // 🆕 추가
    DatabaseSyncService, 
    // MemberSessionService,
  ],
  exports: [
    // ... 기존 exports
    // MemberSessionService,    // 🆕 추가
  ],
})
export class SignalingModule {}
