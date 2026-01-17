import { Injectable, BadRequestException } from '@nestjs/common';
import { Pool } from 'pg';
import { CreateUserDto } from './dto/create-user.dto';
import { OAuth2Client } from 'google-auth-library';

@Injectable()
export class UsersService {
  private pool: Pool;
  private googleClient: OAuth2Client;

  constructor() {
    this.pool = new Pool({
      host: process.env.DB_HOST || 'localhost',
      port: parseInt(process.env.DB_PORT) || 5432,
      database: process.env.DB_NAME || 'ens_db',
      user: process.env.DB_USER || 'postgres',
      password: process.env.DB_PASSWORD || '1234',
    });

    this.googleClient = new OAuth2Client(
      process.env.GOOGLE_CLIENT_ID,
      process.env.GOOGLE_CLIENT_SECRET,
      process.env.GOOGLE_REDIRECT_URI || 'http://localhost:5555/users/auth/google/callback'
    );
  }

  // ============================================
  // 인증 URL 생성 메서드
  // ============================================

  /**
   * Google 인증 URL 생성
   */
  getGoogleAuthUrl(roomId?: string) {
    const scopes = [
      'https://www.googleapis.com/auth/userinfo.profile',
      'https://www.googleapis.com/auth/userinfo.email',
      'https://www.googleapis.com/auth/youtube.readonly' 
    ];

    const authUrl = this.googleClient.generateAuthUrl({
      access_type: 'offline',
      scope: scopes,
      include_granted_scopes: true,
      state: roomId || ''
    });

    return authUrl;
  }

  /**
   * Kakao 인증 URL 생성
   */
  getKakaoAuthUrl(roomId?: string) {
    const clientId = process.env.KAKAO_CLIENT_ID;
    const redirectUri = process.env.KAKAO_REDIRECT_URI || 'http://localhost:5555/users/auth/kakao/callback';
    const state = roomId || '';

    const authUrl = `https://kauth.kakao.com/oauth/authorize?` +
      `client_id=${clientId}` +
      `&redirect_uri=${encodeURIComponent(redirectUri)}` +
      `&response_type=code` +
      `&state=${state}`;

    return authUrl;
  }
/**
   * TikTok 인증 URL 생성
   */
 getTikTokAuthUrl(roomId?: string) {
  const clientKey = process.env.TIKTOK_CLIENT_KEY;
  const redirectUri = process.env.TIKTOK_REDIRECT_URI || 'http://localhost:5555/users/auth/tiktok/callback';
  const state = roomId || '';

  const authUrl = `https://www.tiktok.com/v2/auth/authorize?` +
    `client_key=${clientKey}` +
    `&scope=user.info.basic` +
    `&response_type=code` +
    `&redirect_uri=${encodeURIComponent(redirectUri)}` +
    `&state=${state}`;

  return authUrl;
}
  /**
   * Instagram 인증 URL 생성
   */
  getInstagramAuthUrl(roomId?: string) {
    const clientId = process.env.INSTAGRAM_CLIENT_ID;
    const redirectUri = process.env.INSTAGRAM_REDIRECT_URI || 'http://localhost:5555/users/auth/instagram/callback';
    const state = roomId || '';

    const authUrl = `https://api.instagram.com/oauth/authorize?` +
      `client_id=${clientId}` +
      `&redirect_uri=${encodeURIComponent(redirectUri)}` +
      `&scope=user_profile,user_media` +
      `&response_type=code` +
      `&state=${state}`;

    return authUrl;
  }

  // ============================================
  // 소셜 로그인 통합 처리
  // ============================================

  /**
   * 소셜 로그인 통합 핸들러
   */
  async handleSocialLogin(provider: string, roomId?: string, authCode?: string) {
    console.log(`🔗 [${provider}] 소셜 로그인 처리 시작`, { roomId, hasAuthCode: !!authCode });
    
    try {
      let userData;
      
      switch (provider) {
        case 'google':
          userData = await this.handleGoogleLogin(authCode);
          break;
        case 'kakao':
          userData = await this.handleKakaoLogin(authCode);
          break;
        case 'instagram':
          userData = await this.handleInstagramLogin(authCode);
          break;
        case 'tiktok':
          userData = await this.handleTikTokLogin(authCode);
          break;
        default:
          throw new BadRequestException('지원하지 않는 소셜 로그인 제공자입니다');
      }

      // DB에 사용자 생성
      const createUserDto = {
        nickname: userData.nickname,
        profileColor: userData.profileColor || '#4285f4',
        iconSvg: userData.iconSvg || ''
      };

      const result = await this.createUser(createUserDto);
      
      return {
        ...result,
        socialProvider: provider,
        socialId: userData.socialId,
        email: userData.email
      };

    } catch (error) {
      console.error(`❌ [${provider}] 소셜 로그인 실패:`, error);
      throw new BadRequestException(`${provider} 로그인에 실패했습니다: ${error.message}`);
    }
  }

  // ============================================
  // 개별 소셜 로그인 처리 (Private)
  // ============================================

  /**
   * Google OAuth 처리
   */
  private async handleGoogleLogin(authCode?: string) {
    try {
      if (!authCode) {
        throw new BadRequestException('Google 인증 코드가 필요합니다');
      }

      console.log('🔐 [Google] 인증 코드로 토큰 교환 시작');
      
      const { tokens } = await this.googleClient.getToken(authCode);
      this.googleClient.setCredentials(tokens);

      const userInfoResponse = await fetch(
        `https://www.googleapis.com/oauth2/v2/userinfo?access_token=${tokens.access_token}`
      );
      
      if (!userInfoResponse.ok) {
        throw new Error('Google 사용자 정보 가져오기 실패');
      }

      const userInfo = await userInfoResponse.json();
      console.log('✅ [Google] 사용자 정보 받기 성공');

      return {
        socialId: userInfo.id,
        nickname: userInfo.name || '구글사용자_' + Math.random().toString(36).substr(2, 4),
        email: userInfo.email,
        profileColor: '#4285f4',
        iconSvg: userInfo.picture ? 
          `<svg width="48" height="48" viewBox="0 0 48 48"><image href="${userInfo.picture}" width="48" height="48" clip-path="circle()"/></svg>` :
          '<svg width="48" height="48" viewBox="0 0 48 48"><circle cx="24" cy="24" r="20" fill="#4285f4"/><text x="24" y="28" text-anchor="middle" fill="white" font-size="16">G</text></svg>',
        rawData: userInfo
      };

    } catch (error) {
      console.error('❌ [Google] OAuth 처리 실패:', error);
      throw error;
    }
  }

  /**
   * Kakao OAuth 처리
   */
  private async handleKakaoLogin(authCode?: string) {
    try {
      if (!authCode) {
        throw new BadRequestException('Kakao 인증 코드가 필요합니다');
      }

      console.log('🔐 [Kakao] 인증 코드로 토큰 교환 시작');
      
      const tokenResponse = await fetch('https://kauth.kakao.com/oauth/token', {
        method: 'POST',
        headers: {
          'Content-Type': 'application/x-www-form-urlencoded'
        },
        body: new URLSearchParams({
          grant_type: 'authorization_code',
          client_id: process.env.KAKAO_CLIENT_ID,
          client_secret: process.env.KAKAO_CLIENT_SECRET || '',
          redirect_uri: process.env.KAKAO_REDIRECT_URI || 'http://localhost:5555/users/auth/kakao/callback',
          code: authCode
        })
      });

      if (!tokenResponse.ok) {
        throw new Error('Kakao 토큰 교환 실패');
      }

      const tokenData = await tokenResponse.json();
      console.log('✅ [Kakao] 토큰 받기 성공');

      const userInfoResponse = await fetch('https://kapi.kakao.com/v2/user/me', {
        headers: {
          'Authorization': `Bearer ${tokenData.access_token}`,
          'Content-Type': 'application/x-www-form-urlencoded'
        }
      });

      if (!userInfoResponse.ok) {
        throw new Error('Kakao 사용자 정보 가져오기 실패');
      }

      const userInfo = await userInfoResponse.json();
      console.log('✅ [Kakao] 사용자 정보 받기 성공');

      const kakaoAccount = userInfo.kakao_account || {};
      const profile = kakaoAccount.profile || {};

      return {
        socialId: userInfo.id.toString(),
        nickname: profile.nickname || '카카오사용자_' + Math.random().toString(36).substr(2, 4),
        email: kakaoAccount.email,
        profileColor: '#FEE500',
        iconSvg: profile.profile_image_url ? 
          `<svg width="48" height="48" viewBox="0 0 48 48"><image href="${profile.profile_image_url}" width="48" height="48" clip-path="circle()"/></svg>` :
          '<svg width="48" height="48" viewBox="0 0 48 48"><circle cx="24" cy="24" r="20" fill="#FEE500"/><text x="24" y="28" text-anchor="middle" fill="#381e1e" font-size="16" font-weight="bold">K</text></svg>',
        rawData: userInfo
      };

    } catch (error) {
      console.error('❌ [Kakao] OAuth 처리 실패:', error);
      throw error;
    }
  }

  /**
   * Instagram OAuth 처리
   */
  private async handleInstagramLogin(authCode?: string) {
    try {
      if (!authCode) {
        throw new BadRequestException('Instagram 인증 코드가 필요합니다');
      }

      console.log('🔐 [Instagram] 인증 코드로 토큰 교환 시작');
      
      // 1. Short-lived 액세스 토큰 받기
      const tokenResponse = await fetch('https://api.instagram.com/oauth/access_token', {
        method: 'POST',
        headers: {
          'Content-Type': 'application/x-www-form-urlencoded'
        },
        body: new URLSearchParams({
          client_id: process.env.INSTAGRAM_CLIENT_ID,
          client_secret: process.env.INSTAGRAM_CLIENT_SECRET,
          grant_type: 'authorization_code',
          redirect_uri: process.env.INSTAGRAM_REDIRECT_URI || 'http://localhost:5555/users/auth/instagram/callback',
          code: authCode
        })
      });

      if (!tokenResponse.ok) {
        const errorData = await tokenResponse.json();
        throw new Error(`Instagram 토큰 교환 실패: ${JSON.stringify(errorData)}`);
      }

      const tokenData = await tokenResponse.json();
      console.log('✅ [Instagram] 토큰 받기 성공');

      // 2. Long-lived 토큰으로 교환 (선택사항)
      const longLivedTokenResponse = await fetch(
        `https://graph.instagram.com/access_token?` +
        `grant_type=ig_exchange_token` +
        `&client_secret=${process.env.INSTAGRAM_CLIENT_SECRET}` +
        `&access_token=${tokenData.access_token}`
      );

      const longLivedTokenData = await longLivedTokenResponse.json();

      // 3. 사용자 정보 가져오기
      const userInfoResponse = await fetch(
        `https://graph.instagram.com/me?fields=id,username,account_type&access_token=${longLivedTokenData.access_token}`
      );

      if (!userInfoResponse.ok) {
        throw new Error('Instagram 사용자 정보 가져오기 실패');
      }

      const userInfo = await userInfoResponse.json();
      console.log('✅ [Instagram] 사용자 정보 받기 성공');

      return {
        socialId: userInfo.id,
        nickname: userInfo.username || '인스타사용자_' + Math.random().toString(36).substr(2, 4),
        email: `${userInfo.username}@instagram.com`,
        profileColor: '#E1306C',
        iconSvg: '<svg width="48" height="48" viewBox="0 0 48 48"><defs><linearGradient id="ig-gradient" x1="0%" y1="0%" x2="100%" y2="100%"><stop offset="0%" style="stop-color:#833AB4"/><stop offset="50%" style="stop-color:#FD1D1D"/><stop offset="100%" style="stop-color:#F77737"/></linearGradient></defs><circle cx="24" cy="24" r="20" fill="url(#ig-gradient)"/><text x="24" y="28" text-anchor="middle" fill="white" font-size="16" font-weight="bold">📷</text></svg>',
        rawData: userInfo
      };

    } catch (error) {
      console.error('❌ [Instagram] OAuth 처리 실패:', error);
      throw error;
    }
  }

  /**
   * TikTok OAuth 처리 (준비중)
   */
private async handleTikTokLogin(authCode?: string) {
  try {
    if (!authCode) {
      throw new BadRequestException('TikTok 인증 코드가 필요합니다');
    }

    console.log('🔐 [TikTok] 인증 코드로 토큰 교환 시작');
    
    // 1. 액세스 토큰 받기
    const tokenResponse = await fetch('https://open.tiktokapis.com/v2/oauth/token/', {
      method: 'POST',
      headers: {
        'Content-Type': 'application/x-www-form-urlencoded',
        'Cache-Control': 'no-cache'
      },
      body: new URLSearchParams({
        client_key: process.env.TIKTOK_CLIENT_KEY,
        client_secret: process.env.TIKTOK_CLIENT_SECRET,
        code: authCode,
        grant_type: 'authorization_code',
        redirect_uri: process.env.TIKTOK_REDIRECT_URI || 'http://localhost:5555/users/auth/tiktok/callback'
      })
    });

    if (!tokenResponse.ok) {
      const errorData = await tokenResponse.json();
      throw new Error(`TikTok 토큰 교환 실패: ${JSON.stringify(errorData)}`);
    }

    const tokenData = await tokenResponse.json();
    console.log('✅ [TikTok] 토큰 받기 성공');

    // 2. 사용자 정보 가져오기
    const userInfoResponse = await fetch('https://open.tiktokapis.com/v2/user/info/?fields=open_id,union_id,avatar_url,display_name', {
      method: 'GET',
      headers: {
        'Authorization': `Bearer ${tokenData.data.access_token}`,
        'Content-Type': 'application/json'
      }
    });

    if (!userInfoResponse.ok) {
      throw new Error('TikTok 사용자 정보 가져오기 실패');
    }

    const userInfoData = await userInfoResponse.json();
    const userInfo = userInfoData.data.user;
    console.log('✅ [TikTok] 사용자 정보 받기 성공');

    return {
      socialId: userInfo.union_id || userInfo.open_id,
      nickname: userInfo.display_name || '틱톡사용자_' + Math.random().toString(36).substr(2, 4),
      email: `${userInfo.open_id}@tiktok.com`, // TikTok은 이메일을 제공하지 않음
      profileColor: '#000000',
      iconSvg: userInfo.avatar_url ? 
        `<svg width="48" height="48" viewBox="0 0 48 48"><image href="${userInfo.avatar_url}" width="48" height="48" clip-path="circle()"/></svg>` :
        '<svg width="48" height="48" viewBox="0 0 48 48"><circle cx="24" cy="24" r="20" fill="#000000"/><circle cx="24" cy="24" r="18" fill="#EE1D52"/><circle cx="28" cy="24" r="18" fill="#69C9D0"/><text x="24" y="30" text-anchor="middle" fill="white" font-size="18" font-weight="bold">♪</text></svg>',
      rawData: userInfo
    };

  } catch (error) {
    console.error('❌ [TikTok] OAuth 처리 실패:', error);
    throw error;
  }
}
  // ============================================
  // DB 관련 메서드
  // ============================================

  /**
   * 사용자 생성 (DB 저장)
   */

 async createUser(createUserDto: CreateUserDto) {
    const { nickname, profileColor, iconSvg } = createUserDto; // 🆕 iconSvg 추가

    try {
        // 닉네임 중복 확인
        // const checkQuery = 'SELECT user_id FROM users WHERE nickname = $1';
        // const checkResult = await this.pool.query(checkQuery, [nickname]);

        // if (checkResult.rows.length > 0) {
        //     throw new BadRequestException('이미 사용 중인 닉네임입니다');
        // }

        // 🆕 iconSvg 없으면 기본값
        const defaultIconSvg = '<svg width="100" height="100" viewBox="0 0 100 100" fill="none" stroke="#000" strokeWidth="3" strokeLinecap="round" strokeLinejoin="round"><path d="M 25,35 C 20,15 75,10 80,35 C 88,55 85,80 55,85 C 25,82 18,60 25,35 Z" /><path d="M 45,15 L 43,5" /><path d="M 50,14 L 52,3" /><path d="M 58,15 L 62,7" /><path d="M20,30 C25,20 35,15 45,20" /><path d="M60,15 C70,10 80,20 85,30" /><path d="M30,25 C35,18 45,22 50,25" /><path d="M55,22 C65,18 75,25 80,28" /><path d="M 36,45 C 36,43 40,43 40,45 C 40,47 36,47 36,45 Z" fill="#000" stroke="none" /><path d="M 60,45 C 60,43 64,43 64,45 C 64,47 60,47 60,45 Z" fill="#000" stroke="none" /><path d="M 49,55 C 49,54 51,54 51,55 C 51,56 49,56 49,55 Z" fill="#000" stroke="none" /><path d="M 35,65 Q 50,78 65,63" /><path d="M 23,45 C 15,40 15,60 23,58" /><path d="M 77,45 C 85,40 85,60 77,58" /><path d="M 48,86 L 47,92" strokeWidth="2" /><path d="M 52,86 L 53,91" strokeWidth="2" /></svg>';
        
        const finalIconSvg = iconSvg || defaultIconSvg;

        // 사용자 생성
        const insertQuery = `
            INSERT INTO users (nickname, profile_color, icon_svg)
            VALUES ($1, $2, $3)
            RETURNING user_id, nickname, profile_color, icon_svg, created_at
        `;

        const result = await this.pool.query(insertQuery, [nickname, profileColor, finalIconSvg]);
        const newUser = result.rows[0];

        console.log('✅ [UsersService] 새 사용자 생성:', newUser);

        return {
            success: true,
            user: {
                userId: newUser.user_id,
                nickname: newUser.nickname,
                profileColor: newUser.profile_color,
                iconSvg: newUser.icon_svg, // 🆕 추가
                createdAt: newUser.created_at,
            },
        };
    } catch (error) {
        console.error('❌ [UsersService] 사용자 생성 실패:', error);
        
        if (error instanceof BadRequestException) {
            throw error;
        }

        throw new BadRequestException('사용자 생성에 실패했습니다');
    }
}

  /**
   * 사용자 조회
   */
  async getUserById(userId: string) {
    const query = 'SELECT * FROM users WHERE id = $1';
    const result = await this.pool.query(query, [userId]);
    return result.rows[0] || null;
  }
}