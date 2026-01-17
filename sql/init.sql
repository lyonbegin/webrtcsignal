-- ens_db 데이터베이스로 전환 (이미 생성되어 있어야 함)
\c ens_db

-- users 테이블 생성
CREATE TABLE IF NOT EXISTS users (
    user_id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    nickname VARCHAR(20) NOT NULL,
    profile_color VARCHAR(7) NOT NULL,
    socket_id VARCHAR(100),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    last_login TIMESTAMP
);

-- 인덱스 생성
CREATE INDEX IF NOT EXISTS idx_users_socket_id ON users(socket_id);
CREATE INDEX IF NOT EXISTS idx_users_nickname ON users(nickname);

-- 확인
SELECT 'Users table created successfully!' AS message;
\dt