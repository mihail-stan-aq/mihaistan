import { Controller, Get, Post, Param, HttpCode, HttpStatus, HttpException, InternalServerErrorException } from '@nestjs/common';
import { ClaimsService } from './claims.service';


@Controller('claims')
export class ClaimsController {
    constructor(private readonly claimsService: ClaimsService) {}

    // GET /claims/
    @Get('/')
    getClaims() {
        return this.claimsService.getClaims();
    }

    // GET /claims/{id}
    @Get(':id')
    getClaimStatus(@Param('id') id: string) {
        // The service handles conversion and error (404)
        return this.claimsService.getClaim(parseInt(id, 10));
    }

    // POST /claims/{id}/summarize
    @Post(':id/summarize')
    @HttpCode(HttpStatus.OK) // Ensure a 200 OK status on success response
    async summarizeClaimNotes(@Param('id') id: string) {
      try {
        const receivedClaimId = parseInt(id, 10);
        console.log(`Received request to summarize notes for claim ID: ${receivedClaimId}`);

        const responseOfSummarizeClaim = await this.claimsService.summarizeClaim(receivedClaimId);

        console.log(`Summarization completed for claim ID: ${receivedClaimId}, response: ${JSON.stringify(responseOfSummarizeClaim)}`);

        return responseOfSummarizeClaim;
      } catch (error) {
        // Handle any errors that occur during the summarization process
        console.error('Error summarizing claim notes:', error);

        // NestJS automatically maps InternalServerErrorException to 500
        throw new InternalServerErrorException('Failed to summarize claim notes');
      }
    }

    // Health Check Endpoint (Essential for ACA/Kubernetes)
    @Get('/health')
    getHealth(): { status: string, service: string } {
        return { status: "healthy", service: "claim-status-api" };
    }
}