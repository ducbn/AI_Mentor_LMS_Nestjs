import { Module } from '@nestjs/common';
import { AppI18nModule } from './i18n/i18n.module';
import { PrismaModule } from './common/providers/prisma/prisma.module';

@Module({
  imports: [
    AppI18nModule,
    PrismaModule,
  ],
  controllers: [],
  providers: [],
})
export class AppModule {} 
