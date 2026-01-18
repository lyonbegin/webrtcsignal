import { Controller, Get } from '@nestjs/common';
import { AppService } from './app.service';
import * as dns from 'dns';
import * as util from 'util';


const lookup = util.promisify(dns.lookup);


@Controller('debug')
export class DebugController {
  @Get('network-info')
  async getNetworkInfo() {
    const isRailway = !!process.env.RAILWAY_ENVIRONMENT;
    const domain = process.env.RAILWAY_PUBLIC_DOMAIN?.replace(/^https?:\/\//, '');
    
    let resolvedIp = 'N/A';
    if (domain) {
      try {
        const { address } = await lookup(domain, { family: 4 });
        resolvedIp = address;
      } catch (error) {
        resolvedIp = `Error: ${error.message}`;
      }
    }

    return {
      environment: isRailway ? 'Railway' : 'Local',
      domain: domain || 'Not set',
      resolvedIp: resolvedIp,
      timestamp: new Date().toISOString(),
      envVars: {
        RAILWAY_PUBLIC_DOMAIN: process.env.RAILWAY_PUBLIC_DOMAIN || 'Not set',
        RAILWAY_STATIC_URL: process.env.RAILWAY_STATIC_URL || 'Not set',
        MEDIASOUP_ANNOUNCED_IP: process.env.MEDIASOUP_ANNOUNCED_IP || 'Not set',
      },
    };
  }
}
@Controller()
export class AppController {
  constructor(private readonly appService: AppService) {}

  @Get()
  getHello(): string {
    return this.appService.getHello();
  }
}
