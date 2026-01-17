import { Redis } from 'ioredis';

// ✅ REDIS_URL만 사용 (가장 간단)
const redisConfig = process.env.REDIS_URL || 'redis://localhost:6379';

export const redisPublisher = new Redis(redisConfig, {
  retryStrategy: (times) => {
    const delay = Math.min(times * 50, 2000);
    return delay;
  },
});

redisPublisher.on('connect', () => {
  console.log('✅ [Redis Publisher] Connected to:', redisConfig);
});

redisPublisher.on('error', (err) => {
  console.error('❌ [Redis Publisher] Error:', err);
});