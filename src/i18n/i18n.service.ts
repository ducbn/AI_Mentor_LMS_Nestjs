import { Injectable } from '@nestjs/common';
import { I18nContext, I18nService } from 'nestjs-i18n';

@Injectable()
export class I18nCustomService {
  constructor(private readonly i18n: I18nService) {}

  translate(key: string, options?: any): string {
    const lang = I18nContext.current()?.lang;
    
    return this.i18n.t(key, {
      ...options,
      lang: lang, 
    });
  }

  translateWithLang(key: string, lang: string, args?: any): string {
    return this.i18n.t(key, {
      lang: lang,
      args: args,
    });
  }
}