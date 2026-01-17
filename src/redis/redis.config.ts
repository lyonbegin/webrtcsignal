import { Redis } from 'ioredis';

// Publisher 인스턴스 (메시지 발행용)
export const redisPublisher = new Redis({
  host: process.env.REDIS_HOST || 'localhost',
  port: parseInt(process.env.REDIS_PORT || '6379'),
  retryStrategy: (times) => {
    const delay = Math.min(times * 50, 2000);
    return delay;
  },
});

redisPublisher.on('connect', () => {
  console.log('✅ [Redis Publisher] Connected');
});

redisPublisher.on('error', (err) => {
  console.error('❌ [Redis Publisher] Error:', err);
});