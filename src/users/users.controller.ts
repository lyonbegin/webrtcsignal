import { Controller, Post, Body, Get, Param, HttpCode, HttpStatus, Query, Res } from '@nestjs/common';
import { Response } from 'express';
import { UsersService } from './users.service';
import { CreateUserDto } from './dto/create-user.dto';

@Controller('users')
export class UsersController {
  constructor(private readonly usersService: UsersService) {}

  /**
   * 소셜 로그인 통합 엔드포인트
   * POST /users/auth/social
   */
  @Post('auth/social')
  @HttpCode(HttpStatus.OK)
  async socialLogin(@Body() socialLoginDto: { 
    provider: string; 
    roomId?: string; 
    authCode?: string;
  }) {
    console.log('📥 [UsersController] 소셜 로그인 요청:', socialLoginDto);
    return await this.usersService.handleSocialLogin(
      socialLoginDto.provider, 
      socialLoginDto.roomId, 
      socialLoginDto.authCode
    );
  }

  // ============================================
  // Google OAuth
  // ============================================
  
  /**
   * Google OAuth 콜백
   * GET /users/auth/google/callback
   */
  @Get('auth/google/callback')
  async googleCallback(
    @Query('code') code: string, 
    @Query('state') roomId: string,
    @Res() res: Response
  ) {
    try {
      console.log('📥 [Google] OAuth 콜백:', { hasCode: !!code, roomId });
      
      const result = await this.usersService.handleSocialLogin('google', roomId, code);
      
      // 프론트엔드로 리다이렉트 (성공)
      const redirectUrl = `http://localhost:3000/auth/callback?` +
        `provider=google` +
        `&success=true` +
        // `&userId=${result.user.id}` +
        `&roomId=${roomId || ''}`;
      
      return res.redirect(redirectUrl);
    } catch (error) {
      console.error('❌ [Google] 콜백 처리 실패:', error);
      
      // 프론트엔드로 리다이렉트 (실패)
      const redirectUrl = `http://localhost:3000/auth/callback?` +
        `provider=google` +
        `&success=false` +
        `&error=${encodeURIComponent(error.message)}`;
      
      return res.redirect(redirectUrl);
    }
  }

  /**
   * Google 인증 URL 가져오기
   * GET /users/auth/google/url
   */
  @Get('auth/google/url')
  async getGoogleAuthUrl(@Query('roomId') roomId?: string) {
    return {
      authUrl: this.usersService.getGoogleAuthUrl(roomId),
      roomId
    };
  }

  // ============================================
  // Kakao OAuth
  // ============================================
  
  /**
   * Kakao OAuth 콜백
   * GET /users/auth/kakao/callback
   */
  @Get('auth/kakao/callback')
  async kakaoCallback(
    @Query('code') code: string, 
    @Query('state') roomId: string,
    @Res() res: Response
  ) {
    try {
      console.log('📥 [Kakao] OAuth 콜백:', { hasCode: !!code, roomId });
      
      const result = await this.usersService.handleSocialLogin('kakao', roomId, code);
      
      // 프론트엔드로 리다이렉트 (성공)
      const redirectUrl = `http://localhost:3000/auth/callback?` +
        `provider=kakao` +
        `&success=true` +
        // `&userId=${result.}` +
        `&roomId=${roomId || ''}`;
      
      return res.redirect(redirectUrl);
    } catch (error) {
      console.error('❌ [Kakao] 콜백 처리 실패:', error);
      
      // 프론트엔드로 리다이렉트 (실패)
      const redirectUrl = `http://localhost:3000/auth/callback?` +
        `provider=kakao` +
        `&success=false` +
        `&error=${encodeURIComponent(error.message)}`;
      
      return res.redirect(redirectUrl);
    }
  }

  /**
   * Kakao 인증 URL 가져오기
   * GET /users/auth/kakao/url
   */
  @Get('auth/kakao/url')
  async getKakaoAuthUrl(@Query('roomId') roomId?: string) {
    return {
      authUrl: this.usersService.getKakaoAuthUrl(roomId),
      roomId
    };
  }

  // ============================================
  // Instagram OAuth
  // ============================================
  

  /**
   * Instagram OAuth 콜백
   * GET /users/auth/instagram/callback
   */
  @Get('auth/instagram/callback')
  async instagramCallback(
    @Query('code') code: string, 
    @Query('state') roomId: string,
    @Res() res: Response
  ) {
    try {
      console.log('📥 [Instagram] OAuth 콜백:', { hasCode: !!code, roomId });
      
      const result = await this.usersService.handleSocialLogin('instagram', roomId, code);
      
      // 프론트엔드로 리다이렉트 (성공)
      const redirectUrl = `http://localhost:3000/auth/callback?` +
        `provider=instagram` +
        `&success=true` +
        // `&userId=${result.user.id}` +
        `&roomId=${roomId || ''}`;
      
      return res.redirect(redirectUrl);
    } catch (error) {
      console.error('❌ [Instagram] 콜백 처리 실패:', error);
      
      // 프론트엔드로 리다이렉트 (실패)
      const redirectUrl = `http://localhost:3000/auth/callback?` +
        `provider=instagram` +
        `&success=false` +
        `&error=${encodeURIComponent(error.message)}`;
      
      return res.redirect(redirectUrl);
    }
  }

  /**
   * Instagram 인증 URL 가져오기
   * GET /users/auth/instagram/url
   */
  @Get('auth/instagram/url')
  async getInstagramAuthUrl(@Query('roomId') roomId?: string) {
    return {
      authUrl: this.usersService.getInstagramAuthUrl(roomId),
      roomId
    };
  }
typescript// ===== TikTok OAuth =====

/**
 * TikTok OAuth 콜백
 * GET /users/auth/tiktok/callback
 */
@Get('auth/tiktok/callback')
async tiktokCallback(
  @Query('code') code: string, 
  @Query('state') roomId: string,
  @Res() res: Response
) {
  try {
    console.log('📥 [TikTok] OAuth 콜백:', { hasCode: !!code, roomId });
    
    const result = await this.usersService.handleSocialLogin('tiktok', roomId, code);
    
    // 프론트엔드로 리다이렉트 (성공)
    const redirectUrl = `http://localhost:3000/auth/callback?` +
      `provider=tiktok` +
      `&success=true` +
      // `&userId=${result.userId}` +
      `&roomId=${roomId || ''}`;
    
    return res.redirect(redirectUrl);
  } catch (error) {
    console.error('❌ [TikTok] 콜백 처리 실패:', error);
    
    // 프론트엔드로 리다이렉트 (실패)
    const redirectUrl = `http://localhost:3000/auth/callback?` +
      `provider=tiktok` +
      `&success=false` +
      `&error=${encodeURIComponent(error.message)}`;
    
    return res.redirect(redirectUrl);
  }
}

/**
 * TikTok 인증 URL 가져오기
 * GET /users/auth/tiktok/url
 */
@Get('auth/tiktok/url')
async getTikTokAuthUrl(@Query('roomId') roomId?: string) {
  return {
    authUrl: this.usersService.getTikTokAuthUrl(roomId),
    roomId
  };
}
  // ============================================
  // 기타 엔드포인트
  // ============================================

  /**
   * 회원가입
   * POST /users/signup
   */
  @Post('signup')
  @HttpCode(HttpStatus.CREATED)
  async signup(@Body() createUserDto: CreateUserDto) {
    console.log('📥 [UsersController] 회원가입 요청:', createUserDto);
    return await this.usersService.createUser(createUserDto);
  }

  /**
   * 사용자 정보 조회
   * GET /users/:userId
   */
  @Get(':userId')
  async getUser(@Param('userId') userId: string) {
    console.log('📥 [UsersController] 사용자 조회:', userId);
    const user = await this.usersService.getUserById(userId);
    
    if (!user) {
      return { success: false, message: '사용자를 찾을 수 없습니다' };
    }

    return { success: true, user };
  }
}