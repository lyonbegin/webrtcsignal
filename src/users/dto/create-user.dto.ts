import { IsString, IsNotEmpty, MinLength, MaxLength, Matches, IsOptional } from 'class-validator';

export class CreateUserDto {
  @IsString()
  @IsNotEmpty({ message: '닉네임을 입력해주세요' })
  @MinLength(2, { message: '닉네임은 2자 이상이어야 합니다' })
  @MaxLength(20, { message: '닉네임은 20자 이하여야 합니다' })
  nickname: string;

  @IsString()
  @IsNotEmpty()
  @Matches(/^#[0-9A-F]{6}$/i, { message: '유효한 색상 코드를 입력해주세요' })
  profileColor: string;

  @IsString()
  @IsOptional() // 🆕 선택적 필드
  iconSvg?: string;
}