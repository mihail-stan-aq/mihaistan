<p align="center">
  <a href="http://nestjs.com/" target="blank"><img src="https://nestjs.com/img/logo-small.svg" width="120" alt="Nest Logo" /></a>
</p>

[circleci-image]: https://img.shields.io/circleci/build/github/nestjs/nest/master?token=abc123def456
[circleci-url]: https://circleci.com/gh/nestjs/nest

  <p align="center">A progressive <a href="http://nodejs.org" target="_blank">Node.js</a> framework for building efficient and scalable server-side applications.</p>


## Project structure:
```
   claims-status/       # NestJs service
      src/
         mocks/
            claims.json
            notes.json
         claims.controller.ts
         claims.module.ts
         claims.service.ts
         main.ts
         openai-summarizer.service.ts
      Dockerfile
      openapi.yml
      package-lock.json
      package.json
      tsconfig.build.json
      tsconfig.json
   iac/
      deploy.sh         # build, push & deploy script
   apim/
      Claims Status API.openapi+json.json
      POLICIES.xml
      Screenshot 2025-10-13 015117.png
      Screenshot 2025-10-13 015216.png
   pipelines/
      azure-pipelines.yml
   screenshoots/
      ...
   docker-compose.yml   # For running the containers Locally 
   README.md
```

## 1. Steps to Run project in Cloud 

Login to Azure 
```bash
az login
```

Run the deploy script
```bash
bash iac/deploy.sh
```

### Results from the deployment run
Container app created. Access your app at https://claims-status-service.icymushroom-bdee7661.eastus2.azurecontainerapps.io

### Please check the Evidence(pictures) from the Screenshots directory
```
/screenshots
```

**Checking the logs:**
```
   az containerapp logs show -g claims-status-rg -n claims-status-service --follow --type console
```

**Result:**
```
{"TimeStamp": "2025-10-13T18:02:46.00685", "Log": "Connecting to the container 'claims-status-service'..."}
{"TimeStamp": "2025-10-13T18:02:46.09424", "Log": "Successfully Connected to container: 'claims-status-service' [Revision: 'claims-status-service--0000002', Replica: 'claims-status-service--0000002-74d5b786db-s5t54']"}
{"TimeStamp": "2025-10-13T16:29:49.3186527+00:00", "Log": "F \u001b[32m[Nest] 1  - \u001b[39m10/13/2025, 4:29:48 PM \u001b[32m    LOG\u001b[39m \u001b[38;5;3m[NestFactory] \u001b[39m\u001b[32mStarting Nest application...\u001b[39m"}
{"TimeStamp": "2025-10-13T16:29:49.3186785+00:00", "Log": "F \u001b[32m[Nest] 1  - \u001b[39m10/13/2025, 4:29:48 PM \u001b[32m    LOG\u001b[39m \u001b[38;5;3m[InstanceLoader] \u001b[39m\u001b[32mConfigHostModule dependencies initialized\u001b[39m\u001b[38;5;3m +9ms\u001b[39m"}
{"TimeStamp": "2025-10-13T16:29:49.3186944+00:00", "Log": "F \u001b[32m[Nest] 1  - \u001b[39m10/13/2025, 4:29:48 PM \u001b[32m    LOG\u001b[39m \u001b[38;5;3m[InstanceLoader] \u001b[39m\u001b[32mConfigModule dependencies initialized\u001b[39m\u001b[38;5;3m +1ms\u001b[39m"}
{"TimeStamp": "2025-10-13T16:29:49.3186971+00:00", "Log": "F \u001b[32m[Nest] 1  - \u001b[39m10/13/2025, 4:29:48 PM \u001b[32m    LOG\u001b[39m \u001b[38;5;3m[InstanceLoader] \u001b[39m\u001b[32mClaimsModule dependencies initialized\u001b[39m\u001b[38;5;3m +0ms\u001b[39m"}
{"TimeStamp": "2025-10-13T16:29:49.3186993+00:00", "Log": "F \u001b[32m[Nest] 1  - \u001b[39m10/13/2025, 4:29:48 PM \u001b[32m    LOG\u001b[39m \u001b[38;5;3m[RoutesResolver] \u001b[39m\u001b[32mClaimsController {/claims}:\u001b[39m\u001b[38;5;3m +3ms\u001b[39m"}
{"TimeStamp": "2025-10-13T16:29:49.3187034+00:00", "Log": "F \u001b[32m[Nest] 1  - \u001b[39m10/13/2025, 4:29:48 PM \u001b[32m    LOG\u001b[39m \u001b[38;5;3m[RouterExplorer] \u001b[39m\u001b[32mMapped {/claims, GET} route\u001b[39m\u001b[38;5;3m +2ms\u001b[39m"}
{"TimeStamp": "2025-10-13T16:29:49.318726+00:00", "Log": "F \u001b[32m[Nest] 1  - \u001b[39m10/13/2025, 4:29:48 PM \u001b[32m    LOG\u001b[39m \u001b[38;5;3m[RouterExplorer] \u001b[39m\u001b[32mMapped {/claims/:id, GET} route\u001b[39m\u001b[38;5;3m +1ms\u001b[39m"}
{"TimeStamp": "2025-10-13T16:29:49.3187298+00:00", "Log": "F \u001b[32m[Nest] 1  - \u001b[39m10/13/2025, 4:29:48 PM \u001b[32m    LOG\u001b[39m \u001b[38;5;3m[RouterExplorer] \u001b[39m\u001b[32mMapped {/claims/:id/summarize, POST} route\u001b[39m\u001b[38;5;3m +1ms\u001b[39m"}
{"TimeStamp": "2025-10-13T16:29:49.3187324+00:00", "Log": "F \u001b[32m[Nest] 1  - \u001b[39m10/13/2025, 4:29:48 PM \u001b[32m    LOG\u001b[39m \u001b[38;5;3m[RouterExplorer] \u001b[39m\u001b[32mMapped {/claims/health, GET} route\u001b[39m\u001b[38;5;3m +0ms\u001b[39m"}
{"TimeStamp": "2025-10-13T16:29:49.3187346+00:00", "Log": "F \u001b[32m[Nest] 1  - \u001b[39m10/13/2025, 4:29:48 PM \u001b[32m    LOG\u001b[39m \u001b[38;5;3m[NestApplication] \u001b[39m\u001b[32mNest application successfully started\u001b[39m\u001b[38;5;3m +2ms\u001b[39m"}
{"TimeStamp": "2025-10-13T16:29:49.3187367+00:00", "Log": "F Nest JS Claims Status Service API is running on http://localhost:3000"}
```

**Run a GET api call:**
```
curl -X GET https://claims-status-service.icymushroom-bdee7661.eastus2.azurecontainerapps.io/claims/101
```

**Response:**
```bash
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
100    94  100    94    0     0    143      0 --:--:-- --:--:-- --:--:--   145{"id":101,"status":"Processing","claimant":"Alice Johnson","policy_id":"P-4932","amount":5500}
```


**Run a POST api call:**
```
curl -X POST -H "Content-Type: application/json" -d '' https://claims-status-service.icymushroom-bdee7661.eastus2.azurecontainerapps.io/claims/101/summarize
```

**Response:**
```bash
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
100   531  100   531    0     0    289      0  0:00:01  0:00:01 --:--:--   290{"summary":"The claim was filed on 2025-10-01 and additional documentation was requested from the claimant on 2025-10-03. Medical reports have been received and the review process has started, with an estimated completion in seven days. An investigator has requested more context regarding the incident report.","nextStepRecommendation":"Provide the requested additional context on the incident report to the investigator to avoid delays, and continue monitoring the claim review progress toward timely completion.","claim_id":101}
```


## 2. Steps to configure & run LOCALLY with docker-compose.yml

Docker Compose command to build & run the containers: 
```bash
$ docker-compose up --build -d
```

Test the GET endpoint pe claim ID
```bash
$ curl -X GET -d '' http://localhost:3000/claims/101
```

Test the POST endpoint
```bash
$ curl -X POST -H "Content-Type: application/json" -d '' http://localhost:3000/claims/101/summarize
```

Docker Compose commands to see the containers LOGS: 
```bash
$ docker-compose logs -f
```

Docker Compose commands to put down the containers: 
```bash
$ docker-compose down
```

Docker Clean Up commands: 
```bash
docker stop claims-status
docker rm claims-status
```

Run the nesjJS Project locally with the ENV variables for the OPEN_AI instance
```bash
AZURE_OPENAI_KEY=FTUM**********************************JY5 AZURE_OPENAI_HOST=openai-introspect2b-mihai npm run start:dev
```

Run the Project locally to deploy to Azure
```bash
az login
./iac/deploy.sh
```



## Gen AI assisted taks: 

**Generate Azure DevOps pipeline YAML to be runned by a Self-Hosted Windows Agent**
**Generate mock claims.json and notes.json datasets containing 7 claims and 4 notes blobs).**
**Generate APIM policy snippets for throttling & auth. API Management (APIM) need to be in front of the deployed Azure Container Apps**
**Produce KQL queries for failing requests and high-latency traces. Save a couple of KQL queries for errors/latency**


## KQL Queries for Claims Status Container App Monitoring

### 1. FAILING REQUESTS ANALYSIS 

#### Query 1: HTTP 4xx and 5xx Error Requests (Last 24 hours)
```
ContainerAppConsoleLogs_CL
| where TimeGenerated >= ago(24h)
| where ContainerName_s == "claims-status-service"
| where Log_s contains "ERROR" or Log_s contains "error" or Log_s matches regex @"HTTP/\d\.\d\"\s+[45]\d\d"
| extend HttpStatus = extract(@"HTTP/\d\.\d\"\s+(\d+)", 1, Log_s)
| where isnotempty(HttpStatus) and toint(HttpStatus) >= 400
| summarize ErrorCount = count(), 
           UniqueErrors = dcount(Log_s),
           LatestError = max(TimeGenerated),
           SampleErrors = make_set(Log_s, 5)
    by HttpStatus, bin(TimeGenerated, 5m)
| order by TimeGenerated desc, ErrorCount desc
```

#### Query 2: Claims API Specific Failures
```
ContainerAppConsoleLogs_CL
| where TimeGenerated >= ago(2h)
| where ContainerName_s == "claims-status-service"
| where Log_s contains "/claims" or Log_s contains "ClaimsController" or Log_s contains "claim"
| where Log_s contains "error" or Log_s contains "failed" or Log_s contains "exception"
| extend ClaimId = extract(@"claim[sS]?[/\-_]?(\w+)", 1, Log_s)
| extend Operation = case(
    Log_s contains "GET", "GetClaim",
    Log_s contains "POST", "CreateClaim",
    Log_s contains "PUT", "UpdateClaim",
    Log_s contains "summarize", "SummarizeClaim",
    "Unknown"
)
| summarize FailureCount = count(),
           DistinctClaimIds = dcount(ClaimId),
           SampleFailures = make_set(Log_s, 3)
    by Operation, bin(TimeGenerated, 10m)
| order by TimeGenerated desc, FailureCount desc
```

### 2. HIGH-LATENCY TRACES ANALYSIS ====

#### Query 3: High Response Time Detection (>2 seconds)
```
ContainerAppConsoleLogs_CL
| where TimeGenerated >= ago(6h)
| where ContainerName_s == "claims-status-service"
| where Log_s matches regex @"(\d+\.?\d*)ms|(\d+\.?\d*)s"
| extend ResponseTime_ms = case(
    Log_s contains "ms", todouble(extract(@"(\d+\.?\d*)ms", 1, Log_s)),
    Log_s contains "s", todouble(extract(@"(\d+\.?\d*)s", 1, Log_s)) * 1000,
    0.0
)
| where ResponseTime_ms > 2000  // Greater than 2 seconds
| extend Endpoint = case(
    Log_s contains "/claims/health", "HealthCheck",
    Log_s contains "/claims/" and Log_s contains "/summarize", "SummarizeClaim",
    Log_s contains "/claims/", "GetClaim",
    Log_s contains "/claims", "GetAllClaims",
    "Unknown"
)
| summarize AvgLatency = avg(ResponseTime_ms),
           MaxLatency = max(ResponseTime_ms),
           P95Latency = percentile(ResponseTime_ms, 95),
           SlowRequestCount = count(),
           SampleSlowRequests = make_set(Log_s, 3)
    by Endpoint, bin(TimeGenerated, 15m)
| where AvgLatency > 1000  // Focus on endpoints with avg >1s
| order by TimeGenerated desc, AvgLatency desc
```

#### Query 4: Database Query Performance Analysis
```
ContainerAppConsoleLogs_CL
| where TimeGenerated >= ago(4h)
| where ContainerName_s == "claims-status-service"
| where Log_s contains "query" or Log_s contains "database" or Log_s contains "sql"
| where Log_s matches regex @"(\d+\.?\d*)ms"
| extend QueryTime_ms = todouble(extract(@"(\d+\.?\d*)ms", 1, Log_s))
| extend QueryType = case(
    Log_s contains "SELECT", "Select",
    Log_s contains "INSERT", "Insert",
    Log_s contains "UPDATE", "Update",
    Log_s contains "DELETE", "Delete",
    "Unknown"
)
| where QueryTime_ms > 500  // Queries taking more than 500ms
| summarize SlowQueryCount = count(),
           AvgQueryTime = avg(QueryTime_ms),
           MaxQueryTime = max(QueryTime_ms),
           P90QueryTime = percentile(QueryTime_ms, 90)
    by QueryType, bin(TimeGenerated, 10m)
| order by TimeGenerated desc, AvgQueryTime desc
```

#### Query 6: Azure OpenAI Integration Latency
```
ContainerAppConsoleLogs_CL
| where TimeGenerated >= ago(2h)
| where ContainerName_s == "claims-status-service"
| where Log_s contains "openai" or Log_s contains "summarize" or Log_s contains "AZURE_OPENAI"
| where Log_s matches regex @"(\d+\.?\d*)ms|(\d+\.?\d*)s"
| extend AICallLatency_ms = case(
    Log_s contains "ms", todouble(extract(@"(\d+\.?\d*)ms", 1, Log_s)),
    Log_s contains "s", todouble(extract(@"(\d+\.?\d*)s", 1, Log_s)) * 1000,
    0.0
)
| where AICallLatency_ms > 3000  // AI calls taking more than 3 seconds
| extend ClaimId = extract(@"claim[sS]?[/\-_]?(\w+)", 1, Log_s)
| summarize SlowAICallCount = count(),
           AvgAILatency = avg(AICallLatency_ms),
           MaxAILatency = max(AICallLatency_ms),
           P95AILatency = percentile(AICallLatency_ms, 95),
           DistinctClaims = dcount(ClaimId)
    by bin(TimeGenerated, 20m)
| order by TimeGenerated desc
```