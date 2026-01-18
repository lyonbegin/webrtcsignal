// NestJS Core 모듈 및 Reflector 임포트
import { NestFactory, Reflector } from '@nestjs/core';
// 애플리케이션의 루트 모듈 임포트
import { AppModule } from './app.module';
// 공통 모듈 (직렬화 인터셉터, 로거, 유효성 검사 파이프) 임포트
import {
  ClassSerializerInterceptor,
  Logger,
  ValidationPipe,
} from '@nestjs/common';
// Fastify 어댑터 및 NestFastifyApplication 타입 임포트 (Express 대신 Fastify 사용)
import { FastifyAdapter, NestFastifyApplication } from '@nestjs/platform-fastify';
// Winston 로거 유틸리티 임포트
import { winstonLogger } from './common/logger/winston.util';
// Swagger (API 문서) 관련 모듈 임포트
import { SwaggerModule, DocumentBuilder } from '@nestjs/swagger';
// Fastify에서 사용할 쿠키 파서 플러그인 임포트 (Express의 cookie-parser 대체)
import * as fastifyCookie from '@fastify/cookie';
// Passport 라이브러리 자체는 유지 (Fastify 통합 방식은 다름)
import * as passport from 'passport';

// NestJS 애플리케이션을 초기화하고 실행하는 클래스
class Application {
  private logger = new Logger(Application.name); // 로거 인스턴스 생성
  private DEV_MODE: boolean; // 개발 모드 여부
  private PORT: string; // 서버 포트
  private corsOriginList: string[]; // CORS 허용 Origin 목록
  private ADMIN_USER: string; // Swagger 문서 접근을 위한 관리자 사용자 이름
  private ADMIN_PASSWORD: string; // Swagger 문서 접근을 위한 관리자 비밀번호
  private Domain: string; // 서버 도메인 (로그 출력용)

  // NestFastifyApplication 타입으로 서버 인스턴스 주입 (타입 변경)
  constructor(private server: NestFastifyApplication) {
    this.server = server;

    // SECRET_KEY 환경 변수 설정 여부 확인 (필요시 .env 파일에 추가)
    if (!process.env.SECRET_KEY) this.logger.error('Set "SECRET" env');
    // 개발 모드 설정 (NODE_ENV가 'production'이 아니면 개발 모드)
    this.DEV_MODE = process.env.NODE_ENV === 'production' ? false : true;
    // 서버 포트 설정 (사용자가 5555로 명시)
    this.PORT = process.env.PORT || '5555';
    // CORS 허용 Origin 목록 설정 (환경 변수 또는 기본값)
    // http://localhost:3000과 https://localhost:3000을 명시적으로 포함하여 CORS 오류 해결
    this.corsOriginList = ['http://localhost:4321', 'https://localhost:4321','http://localhost:3000', 'https://localhost:3000','http://localhost:3001', 'https://localhost:3001', '*']
   

    // 관리자 계정 정보 설정
    this.ADMIN_USER = process.env.ADMIN_USER || 'username';
    this.ADMIN_PASSWORD = process.env.ADMIN_PASSWORD || '1234';
    // 도메인 설정
    this.Domain = process.env.DOMAIN || 'http://localhost';
  }

  // API 문서 접근을 위한 Basic 인증 설정 (Fastify에 맞게 조정 필요)
  private setUpBasicAuth() {
    // Express의 expressBasicAuth는 Fastify와 직접 호환되지 않습니다.
    // Fastify용 기본 인증 플러그인(@fastify/basic-auth 등)을 사용하거나,
    // NestJS Guard/Interceptor를 통해 직접 인증 로직을 구현해야 합니다.
    // 현재는 경고 메시지를 남기고 코드를 주석 처리하여 에러를 방지합니다.
    this.logger.warn('Warning: BasicAuth for Fastify requires a Fastify-specific plugin or custom implementation. `express-basic-auth` is not compatible.');
    /*
    // 이전 Express Basic Auth 코드 (Fastify에서는 작동하지 않음):
    this.server.use(
      ['/api-docs', '/docs', '/docs-json'],
      expressBasicAuth({
        challenge: true,
        users: {
          [this.ADMIN_USER]: this.ADMIN_PASSWORD,
        },
      }),
    );
    */
  }

  // OpenAPI (Swagger) 문서 설정 미들웨어
  private setUpOpenAPIMiddleware() {
    SwaggerModule.setup(
      'api-docs', // Swagger 문서에 접근할 경로
      this.server, // NestJS 애플리케이션 인스턴스
      SwaggerModule.createDocument( // Swagger 문서 객체 생성
        this.server,
        new DocumentBuilder()
          .setTitle('API DOCS') // 문서 제목
          .setDescription('nestJS boilerplate') // 문서 설명
          .setVersion('1.0') // API 버전
          .build(),
      ),
    );
  }

  // 전역 미들웨어 및 인터셉터 설정
  private async setUpGlobalMiddleware() {
    // CORS 설정: 지정된 Origin에서의 요청을 허용하고 자격 증명(쿠키)을 허용
    // NestJS의 enableCors는 Express와 Fastify 모두에서 동일하게 작동합니다.
    this.server.enableCors({
      origin: this.corsOriginList,
      credentials: true,
    });

    // Fastify용 쿠키 파서 플러그인 등록 (Express의 cookieParser 대체)
    // Fastify 플러그인은 비동기적으로 등록될 수 있으므로 'await' 사용
    await this.server.register(fastifyCookie);

    // Basic 인증 설정 (위에 설명된 대로 Fastify에 맞게 수정 필요)
    this.setUpBasicAuth();
    // OpenAPI 문서 미들웨어 설정
    this.setUpOpenAPIMiddleware();

    // 전역 유효성 검사 파이프 설정
    this.server.useGlobalPipes(
      new ValidationPipe({
        transform: true, // DTO 자동 변환 활성화
      }),
    );

    // Passport 초기화 (Passport의 Fastify 통합 방식은 Express와 다를 수 있음)
    // Fastify에서 Passport를 사용하려면 Fastify의 register 훅을 통해 미들웨어로 등록하거나
    // NestJS Guard를 사용하여 Passport 전략을 적용하는 것을 고려해야 합니다.
    // 현재 `passport` 라이브러리만 임포트하고 있으며, Fastify에 맞는 초기화 로직이 필요합니다.
    this.logger.warn('Warning: Passport.initialize() integration for Fastify might need specific Fastify-compatible setup. Current `passport.initialize()` might not work directly.');
    /*
    // 예시: Fastify의 Hooks를 사용하여 Passport를 등록하는 방식 (직접 구현 필요)
    await this.server.register(async (fastifyInstance) => {
      fastifyInstance.use(passport.initialize());
      // fastifyInstance.use(passport.session()); // 세션 사용 시 (필요한 경우)
    });
    */

    // 전역 ClassSerializerInterceptor 설정 (응답 객체 직렬화)
    this.server.useGlobalInterceptors(
      new ClassSerializerInterceptor(this.server.get(Reflector)),
    );

    // Fastify에서 정적 파일 서빙이 필요한 경우 (예시, 필요 시 주석 해제 후 관련 패키지 설치)
    /*
    // import * as fastifyStatic from '@fastify/static';
    // import { join } from 'path';
    // await this.server.register(fastifyStatic, {
    //   root: join(__dirname, '..', 'public'), // 'public' 폴더를 정적 파일 루트로 예시
    //   prefix: '/public/', // 클라이언트가 접근할 URL 접두사
    // });
    */
  }

  // 애플리케이션 부트스트랩 메서드
  async bootstrap() {
    await this.setUpGlobalMiddleware(); // 전역 미들웨어 설정 적용
    // Fastify의 listen 메서드 시그니처에 맞게 변경 (host와 port를 객체 형태로 전달)
    await this.server.listen({ port: parseInt(this.PORT), host: '0.0.0.0' });
  }

  // 서버 시작 로그 출력
  startLog() {

     console.log('Railway PORT:', process.env.PORT); // Railway가 할당한 포트 출력

     
    if (this.DEV_MODE) {
      this.logger.log(`✅ Server on ${this.Domain}:${this.PORT}`);
    } else {
      this.logger.log(`✅ Server on port ${this.PORT}...`);
    }
  }

  // 서버 에러 로그 출력
  errorLog(error: string) {
    this.logger.error(`🆘 Server error ${error}`);
  }
}

// 애플리케이션 초기화 함수
async function init(): Promise<void> {
  // NestFactory.create를 사용하여 Fastify 어댑터로 NestJS 애플리케이션 생성
  const server = await NestFactory.create<NestFastifyApplication>(
    AppModule,
    new FastifyAdapter(), // Fastify로 전환하는 핵심 부분: FastifyAdapter 인스턴스 전달
    { logger: winstonLogger },
  );
  const app = new Application(server); // Application 인스턴스 생성
  await app.bootstrap(); // 애플리케이션 부트스트랩
  app.startLog(); // 시작 로그 출력
}

// 애플리케이션 초기화 실패 시 에러 로깅
init().catch((error) => {
  new Logger('init').error(error);
});
