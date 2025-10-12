import { Injectable, NotFoundException, InternalServerErrorException, HttpCode } from '@nestjs/common';

// Import mock data from external JSON files
// Keys are strings in JSON, so we treat the imported objects as such.
import claimsData from './mocks/claims.json';
import notesData from './mocks/notes.json';
import { OpenAISummarizerService } from './openai-summarizer.service';  

@Injectable()
export class ClaimsService {
    constructor(private readonly openAIService: OpenAISummarizerService) {}


    /**
     * Retrieves all the claims as an array.
     * @returns An array of all claim objects
     */
    getClaims(): any[] {
        console.log(`Retrieving all claims`);

        // Convert the claims object to an array of claim objects
        const claimsArray = Object.values(claimsData);
        console.log(`Returning ${claimsArray.length} claims as an array`);
        
        return claimsArray;
    }

    /**
     * Retrieves the static claim status by ID.
     */
    getClaim(id: number): any {
        const claim = claimsData[id];
        if (!claim) {
            throw new NotFoundException(`Claim ID ${id} not found.`);
        }
        return claim;
    }

    /**
     * Retrieves internal notes and requests a summary (mocked).
     */
    async summarizeClaim(id: number): Promise<{ summary: string; nextStepRecommendation: string; claim_id: number; status?: string }> {
        const notes = notesData[id];

        console.log(`Retrieved ${notes ? notes.length : 0} notes for claim ID ${id} and they are:`, JSON.stringify(notes));

        if (!notes || notes.length === 0) {
            // Returning 200 with a descriptive message if no notes exist
            return {
                summary: `No internal notes found for claim ID ${id}.`,
                nextStepRecommendation: "Provide valid notes for summarization.",   
                claim_id: id,
                status: "notes_missing"
            };
        }

        try {
            // This is where the real OpenAI call logic would be.
            const result = await this.openAIService.summarizeNotes(notes);

            return { 
                summary: result.summary, 
                nextStepRecommendation: result.nextStepRecommendation,
                claim_id: id 
            };
        } catch (e) {
            // Log real error for debugging
            console.error(`FATAL ERROR: Azure OpenAI mock call failed for claim ${id}:`, e);
            // NestJS automatically maps InternalServerErrorException to 500
            throw new InternalServerErrorException("Failed to generate summary due to an external service error (OpenAI).");
        }
    }
}
