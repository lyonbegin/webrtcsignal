import { IsString, IsNotEmpty, IsOptional, IsBoolean, IsInt, Min, Max, MaxLength, ValidateNested, IsUUID } from 'class-validator';
import { Type } from 'class-transformer';

// 콘텐츠 DTO
class ContentDto {
  @IsString()
  @IsNotEmpty()
  type: string; // 'youtube', 'instagram', 'tiktok', 'web'

  @IsString()
  @IsOptional()
  url?: string; // 링크 입력 시

  @IsString()
  @IsNotEmpty()
  @MaxLength(1000)
  title: string;

  @IsString()
  @IsOptional()
  @MaxLength(100)
  keyword?: string;

  @IsString()
  @IsOptional()
  thumbnail?: string;
}

// 방 생성 DTO
export class CreateRoomDto {
  // ⭐ 추가: 선택적 roomId (없으면 자동 생성)
  @IsString()
  @IsOptional()
  roomId?: string;

  @ValidateNested()
  @Type(() => ContentDto)
  content: ContentDto;

  @IsString()
  @IsNotEmpty()
  @MaxLength(100)
  botType: string;

  @IsString()
  @IsOptional()
  @MaxLength(100)
  roomName?: string; // 없으면 자동 생성

  @IsString()
  @IsNotEmpty()
  hostUserId: string;

  @IsBoolean()
  @IsOptional()
  isPublic?: boolean;

  @IsInt()
  @IsOptional()
  @Min(2)
  @Max(1000)
  maxParticipants?: number;
}