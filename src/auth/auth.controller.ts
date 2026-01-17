import { Controller, Get, Headers } from '@nestjs/common';
import { AuthService } from './auth.service';

@Controller('auth')
export class AuthController {
  constructor(private authService: AuthService) {}

  @Get('auto-login')
  async autoLogin(@Headers('userid') userId: string) {
    console.log('🔐 [AuthController] 자동 로그인 요청:', userId);
    
    if (!userId) {
      return { success: false, message: '유저 ID 없음' };
    }

    return await this.authService.autoLogin(userId);
  }
}