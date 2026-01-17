import { Controller, Post, Body, Get, Param, HttpCode, HttpStatus, Query, Res } from '@nestjs/common';
import { Response } from 'express';
import { UsersService } from './users.service';
import { CreateUserDto } from './dto/create-user.dto';

@Controller('users')
export class UsersController {
  // ✅ 환경 변수로 프론트엔드 URL 관리
  private readonly frontendUrl: string;

  constructor(private readonly usersService: UsersService) {
    this.frontendUrl = process.env.FRONTEND_URL || 'http://localhost:3000';
  }

  /**
   * 소셜 로그인 통합 엔드포인트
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
  
  @Get('auth/google/callback')
  async googleCallback(
    @Query('code') code: string, 
    @Query('state') roomId: string,
    @Res() res: Response
  ) {
    try {
      console.log('📥 [Google] OAuth 콜백:', { hasCode: !!code, roomId });
      
      const result = await this.usersService.handleSocialLogin('google', roomId, code);
      
      // ✅ 환경 변수 사용
      const redirectUrl = `${this.frontendUrl}/auth/callback?` +
        `provider=google` +
        `&success=true` +
        `&roomId=${roomId || ''}`;
      
      return res.redirect(redirectUrl);
    } catch (error) {
      console.error('❌ [Google] 콜백 처리 실패:', error);
      
      const redirectUrl = `${this.frontendUrl}/auth/callback?` +
        `provider=google` +
        `&success=false` +
        `&error=${encodeURIComponent(error.message)}`;
      
      return res.redirect(redirectUrl);
    }
  }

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
  
  @Get('auth/kakao/callback')
  async kakaoCallback(
    @Query('code') code: string, 
    @Query('state') roomId: string,
    @Res() res: Response
  ) {
    try {
      console.log('📥 [Kakao] OAuth 콜백:', { hasCode: !!code, roomId });
      
      const result = await this.usersService.handleSocialLogin('kakao', roomId, code);
      
      // ✅ 환경 변수 사용
      const redirectUrl = `${this.frontendUrl}/auth/callback?` +
        `provider=kakao` +
        `&success=true` +
        `&roomId=${roomId || ''}`;
      
      return res.redirect(redirectUrl);
    } catch (error) {
      console.error('❌ [Kakao] 콜백 처리 실패:', error);
      
      const redirectUrl = `${this.frontendUrl}/auth/callback?` +
        `provider=kakao` +
        `&success=false` +
        `&error=${encodeURIComponent(error.message)}`;
      
      return res.redirect(redirectUrl);
    }
  }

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
  
  @Get('auth/instagram/callback')
  async instagramCallback(
    @Query('code') code: string, 
    @Query('state') roomId: string,
    @Res() res: Response
  ) {
    try {
      console.log('📥 [Instagram] OAuth 콜백:', { hasCode: !!code, roomId });
      
      const result = await this.usersService.handleSocialLogin('instagram', roomId, code);
      
      // ✅ 환경 변수 사용
      const redirectUrl = `${this.frontendUrl}/auth/callback?` +
        `provider=instagram` +
        `&success=true` +
        `&roomId=${roomId || ''}`;
      
      return res.redirect(redirectUrl);
    } catch (error) {
      console.error('❌ [Instagram] 콜백 처리 실패:', error);
      
      const redirectUrl = `${this.frontendUrl}/auth/callback?` +
        `provider=instagram` +
        `&success=false` +
        `&error=${encodeURIComponent(error.message)}`;
      
      return res.redirect(redirectUrl);
    }
  }

  @Get('auth/instagram/url')
  async getInstagramAuthUrl(@Query('roomId') roomId?: string) {
    return {
      authUrl: this.usersService.getInstagramAuthUrl(roomId),
      roomId
    };
  }

  // ============================================
  // TikTok OAuth
  // ============================================

  @Get('auth/tiktok/callback')
  async tiktokCallback(
    @Query('code') code: string, 
    @Query('state') roomId: string,
    @Res() res: Response
  ) {
    try {
      console.log('📥 [TikTok] OAuth 콜백:', { hasCode: !!code, roomId });
      
      const result = await this.usersService.handleSocialLogin('tiktok', roomId, code);
      
      // ✅ 환경 변수 사용
      const redirectUrl = `${this.frontendUrl}/auth/callback?` +
        `provider=tiktok` +
        `&success=true` +
        `&roomId=${roomId || ''}`;
      
      return res.redirect(redirectUrl);
    } catch (error) {
      console.error('❌ [TikTok] 콜백 처리 실패:', error);
      
      const redirectUrl = `${this.frontendUrl}/auth/callback?` +
        `provider=tiktok` +
        `&success=false` +
        `&error=${encodeURIComponent(error.message)}`;
      
      return res.redirect(redirectUrl);
    }
  }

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

  @Post('signup')
  @HttpCode(HttpStatus.CREATED)
  async signup(@Body() createUserDto: CreateUserDto) {
    console.log('📥 [UsersController] 회원가입 요청:', createUserDto);
    return await this.usersService.createUser(createUserDto);
  }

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