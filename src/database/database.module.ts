// 📍 위치: src/database/database.module.ts 확인/수정

import { Module } from '@nestjs/common';
import { DatabaseSyncService } from './database-sync.service';
import { Pool } from 'pg'; // 🆕 추가

const poolProvider = {
  provide: Pool,
  useFactory: () => {
    return new Pool({
      host: '127.0.0.1',
      port: 5432,
      database: 'ens_db',
      user: 'postgres',
      password: '1234',
    });
  },
};

@Module({
  providers: [
    DatabaseSyncService,
    poolProvider, // 🆕 추가
  ],
  exports: [
    DatabaseSyncService,
    Pool, // 🆕 Pool을 export해야 다른 모듈에서 사용 가능
  ],
})
export class DatabaseModule {}