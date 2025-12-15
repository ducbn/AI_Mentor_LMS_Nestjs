import {
  CallHandler,
  ExecutionContext,
  Injectable,
  NestInterceptor,
  Logger,
} from '@nestjs/common';
import { Observable, map } from 'rxjs';
import { toZonedTime, format } from 'date-fns-tz';

@Injectable()
export class TimezoneInterceptor implements NestInterceptor {
  private readonly logger = new Logger(TimezoneInterceptor.name);
  // Múi giờ mặc định nếu Client không gửi header
  private readonly defaultTimezone = 'Asia/Ho_Chi_Minh';

  intercept(context: ExecutionContext, next: CallHandler): Observable<any> {
    const request = context.switchToHttp().getRequest();
    let timeZone = request.headers['x-timezone'] as string;

    if (!timeZone || !this.isValidTimezone(timeZone)) {
      timeZone = this.defaultTimezone;
    }

    return next.handle().pipe(
      map((data) => this.transformToTimezone(data, timeZone)),
    );
  }

  private transformToTimezone(val: any, timeZone: string): any {
    if (val === null || val === undefined) return val;
    if (val instanceof Date) {
      try {
        const zonedDate = toZonedTime(val, timeZone);
        return format(zonedDate, "yyyy-MM-dd'T'HH:mm:ssXXX", { timeZone });
      } catch (error) {
        return val;
      }
    }

    if (Array.isArray(val)) {
      return val.map((item) => this.transformToTimezone(item, timeZone));
    }
    if (typeof val === 'object') {
      const out: any = {};
      for (const k of Object.keys(val)) {
        out[k] = this.transformToTimezone(val[k], timeZone);
      }
      return out;
    }
    return val;
  }

  private isValidTimezone(tz: string): boolean {
    try {
      Intl.DateTimeFormat(undefined, { timeZone: tz });
      return true;
    } catch (ex) {
      return false;
    }
  }
}