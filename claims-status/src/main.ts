import { NestFactory } from '@nestjs/core';
import { ClaimsModule } from './claims.module';

async function bootstrap() {
  const app = await NestFactory.create(ClaimsModule);
  // Listen on a specific port for incoming HTTP requests
  const port = 3000;
  await app.listen(port);
  console.log(`Nest JS Claims Status Service API is running on http://localhost:${port}`);
}
bootstrap();