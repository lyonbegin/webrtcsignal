import { Module } from '@nestjs/common';
import { HttpModule } from '@nestjs/axios';
import { ConfigModule } from '@nestjs/config';
import { AppController, DebugController } from './app.controller';
import { AppService } from './app.service';
import { MediasoupModule } from './mediasoup/mediasoup.module';
import { SignalingModule } from './signaling/signaling.module';
import { UsersModule } from './users/users.module'; 
import { RoomsModule } from './rooms/rooms.module';
import { RecoveryService } from './recovery/recovery.service';
import { UnifiedSessionService } from './session/unified-session.service';
// import { MemberSessionService } from './session/member-session.service'; // 🆕 추가
import { DatabaseSyncService } from './database/database-sync.service';
import { AuthModule } from './auth/auth.module';
import { DatabaseModule } from './database/database.module';

@Module({
  imports: [
    ConfigModule.forRoot({
      isGlobal: true,
    }),
    UsersModule,
    RoomsModule, 
    HttpModule,
    MediasoupModule,
    SignalingModule,
    AuthModule, 
    DatabaseModule,
  ],
controllers: [AppController, DebugController],
  providers: [
    AppService,
    RecoveryService,
    UnifiedSessionService,   // 🔧 기존 (필요시 제거 예정)
    // MemberSessionService,    // 🆕 새로운 멤버 세션 관리
    DatabaseSyncService,
  ],
})
export class AppModule {}