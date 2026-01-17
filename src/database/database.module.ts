// 📍 src/database/database.module.ts

import { Module } from '@nestjs/common';
import { DatabaseSyncService } from './database-sync.service';
import { Pool } from 'pg';

const poolProvider = {
  provide: Pool,
  useFactory: () => {
    // ✅ 환경 변수 사용
    return new Pool({
      connectionString: process.env.DATABASE_URL || 'postgresql://postgres:1234@127.0.0.1:5432/ens_db',
    });
  },
};

@Module({
  providers: [
    DatabaseSyncService,
    poolProvider,
  ],
  exports: [
    DatabaseSyncService,
    Pool,
  ],
})
export class DatabaseModule {}