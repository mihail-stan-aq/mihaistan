import { Module } from '@nestjs/common';
import { ClaimsController } from './claims.controller';
import { ClaimsService } from './claims.service';
import { OpenAISummarizerService } from './openai-summarizer.service';

@Module({
  imports: [],
  controllers: [ClaimsController],
  providers: [ClaimsService, OpenAISummarizerService],
})
export class ClaimsModule {}