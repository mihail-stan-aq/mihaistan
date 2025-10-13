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

**Result:**
```bash
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
100    94  100    94    0     0    143      0 --:--:-- --:--:-- --:--:--   145{"id":101,"status":"Processing","claimant":"Alice Johnson","policy_id":"P-4932","amount":5500}
```


**Run a POST api call:**
```
curl -X POST -H "Content-Type: application/json" -d '' https://claims-status-service.icymushroom-bdee7661.eastus2.azurecontainerapps.io/claims/101/summarize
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



## Problems during ACA deployment, where AI helped: 

### 1) Problem
```
Code: RequestDisallowedByPolicy
Message: Resource 'dapr-redis-32746' was disallowed by policy. Policy identifiers: '[{"policyAssignment":{"name":"AzureB2C","id":"/subscriptions/68674729-bf3f-4318-9737-2752e8d55809/providers/Microsoft.Authorization/policyAssignments/3b46d691-4ad0-43f1-863c-89191fa86395"},"policyDefinition":{"name":"AzureB2C_denyHDInsightPolicy","id":"/subscriptions/68674729-bf3f-4318-9737-2752e8d55809/providers/Microsoft.Authorization/policyDefinitions/AzureB2C_denyHDInsightPolicy","version":"1.0.0"},"policySetDefinition":{"name":"AzureB2C","id":"/subscriptions/68674729-bf3f-4318-9737-2752e8d55809/providers/Microsoft.Authorization/policySetDefinitions/AzureB2C","version":"1.0.0"}}]'.
Target: dapr-redis-32746
Additional Information:Type: PolicyViolation
```

**AI response:**
```
This error message means that an Azure Policy in your subscription is preventing you from creating an Azure Cache for Redis instance. The policy is named AzureB2C_denyHDInsightPolicy, but it's incorrectly configured to also block the Redis resource type.

You cannot bypass an Azure Policy with a CLI command. The definitive solution is to have an Azure administrator for your subscription either:

Remove the policy assignment that is blocking the resource.

Modify the policy definition to exclude Azure Cache for Redis.

If you are unable to get the policy changed, the only workaround is to use a different resource that is not disallowed by the policy. A great alternative is Azure Cosmos DB for Redis, which provides a managed Redis API that Dapr can connect to.

If you would like the updated commands to use Azure Cosmos DB, please let me know.
```