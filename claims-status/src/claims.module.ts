import { Module } from '@nestjs/common';
import { ClaimsController } from './claims.controller';
import { ClaimsService } from './claims.service';
import { OpenAISummarizerService } from './openai-summarizer.service';
import { ConfigModule } from '@nestjs/config';

@Module({
  imports: [ConfigModule],
  controllers: [ClaimsController],
  providers: [ClaimsService, OpenAISummarizerService],
})
export class ClaimsModule {}