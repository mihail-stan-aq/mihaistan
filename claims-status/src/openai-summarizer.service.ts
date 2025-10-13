import { Injectable, Logger, LoggerService, Inject } from '@nestjs/common';
import { ConfigService } from '@nestjs/config';
import axios from 'axios';

@Injectable()
export class OpenAISummarizerService {
    constructor(
        private readonly configService: ConfigService,
    //     @Inject(Logger)
    //     private logger: LoggerService,
    ) {}
    
    // Placeholder Azure OpenAI Configuration
    private AZURE_OPENAI_HOST; //  = process.env.AZURE_OPENAI_HOST;
    private AZURE_OPENAI_ENDPOINT; // = 'https://' + (process.env.AZURE_OPENAI_HOST) + '.openai.azure.com';
    private AZURE_OPENAI_KEY; // = process.env.AZURE_OPENAI_KEY;
    private readonly AZURE_OPENAI_DEPLOYMENT_NAME = 'gpt-4.1';
    private readonly API_VERSION = '2025-01-01-preview';

    async summarizeNotes(notes: string[]): Promise<{summary: string, nextStepRecommendation: string}> {
        console.log("Starting summarization of notes with Azure OpenAI...");

        var prompt = "Original content of notes:\n";
        if (!notes || notes.length === 0) {
            return {summary: "No notes were provided for summarization.", nextStepRecommendation: "Provide valid notes for summarization."};
        } else  {
            const concatenatedNotes = notes.join('\n');
            prompt = prompt +`${concatenatedNotes}`;
            console.log("These are the notes in one text:\n", prompt);
        }

        this.AZURE_OPENAI_HOST = this.configService.get<string>('AZURE_OPENAI_HOST') || 'openai-introspect2b-claim2'; 
        this.AZURE_OPENAI_ENDPOINT = 'https://' + this.AZURE_OPENAI_HOST + '.openai.azure.com';
        this.AZURE_OPENAI_KEY = this.configService.get<string>('AZURE_OPENAI_KEY');
        console.log("Using Azure OpenAI Endpoint:", this.AZURE_OPENAI_ENDPOINT);
        console.log("Using Azure OpenAI Key: ....", (this.AZURE_OPENAI_KEY || '').slice(-5));

        if (!this.AZURE_OPENAI_HOST || this.AZURE_OPENAI_HOST?.length === 0) {
            throw new Error("Azure OpenAI Host is not set. Please configure AZURE_OPENAI_HOST environment variable.");
        }
        if (!this.AZURE_OPENAI_KEY || this.AZURE_OPENAI_KEY?.length === 0) {
            throw new Error("Azure OpenAI Key is not set. Please configure AZURE_OPENAI_KEY environment variable.");
        }
    
        // Azure OpenAI Chat Completions URL
        const url = `${this.AZURE_OPENAI_ENDPOINT}/openai/deployments/${this.AZURE_OPENAI_DEPLOYMENT_NAME}/chat/completions?api-version=${this.API_VERSION}`;

        // const generatedSummary = "This is a mocked summary of the claim notes."; 

        try {
            const response = await axios.post(url, {
                messages: [
                    { role: "system", content: `You are a helpful assistant that summarizes insurance claim notes into structured data JSON response.
Provide a next-step recommendation.

Summarize the following notes into 3 sections: 
- "original-notes"
- "summary"
- "next-step-recommendation"
                    ` },

                    { role: "user", content: prompt }
                ],
                max_tokens: 1000,
            }, {
                headers: {
                    'Content-Type': 'application/json',
                    'api-key': this.AZURE_OPENAI_KEY,
                }
            });
            console.log("Azure OpenAI response data:", JSON.stringify(response.data, null, 2));

            const openAiModelResponse = response.data?.choices?.[0]?.message?.content || '';

            if (!openAiModelResponse) {
                // If the simulated/real API returns an empty summary
                throw new Error("Azure OpenAI returned an unexpected response structure or empty content.");
            } else {
                const parsedResponse = JSON.parse(openAiModelResponse);
                // console.log("Parsed Azure OpenAI response JSON:", parsedResponse);

                const originalNotes = parsedResponse["original-notes"];
                const summaryText = parsedResponse["summary"];
                const nextStepRecommendationText = parsedResponse["next-step-recommendation"];
                
                console.log("Parsed Azure OpenAI response:", { originalNotes, summaryText, nextStepRecommendationText });

                return {summary: summaryText, nextStepRecommendation: nextStepRecommendationText};
            }
        } catch (error) {
            console.error("Azure OpenAI API call failed:", error);

            throw new Error("Failed to connect to or process response from Azure OpenAI.");
        }
        
    }
}