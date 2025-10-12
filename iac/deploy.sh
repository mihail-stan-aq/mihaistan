#!/usr/bin/env bash
set -euo pipefail

ROOT_DIR=$(dirname "$(realpath "$0")")

# ==== CONFIG ====
RESOURCE_GROUP=${RESOURCE_GROUP:-claims-status-rg}
LOCATION=${LOCATION:-eastus2}
ACR_NAME="intro2bacr678" # ${ACR_NAME:-dapracr$RANDOM}
ENVIRONMENT=${ENVIRONMENT:-claims-status-env}
CLAIMS_STATUS_APP=${CLAIMS_STATUS_APP:-claims-status-service}
AZURE_OPENAI_HOST=${AZURE_OPENAI_HOST:-openai-introspect2b-claims1}

echo "RESOURCE GROUP: $RESOURCE_GROUP"
echo "LOCATION: $LOCATION"
echo "ACR_NAME: $ACR_NAME"
echo "ENVIRONMENT: $ENVIRONMENT"
echo "CLAIMS_STATUS_APP: $CLAIMS_STATUS_APP"

echo "Install the Azure CLI extension for Container Apps:"
az extension add --name containerapp --upgrade --allow-preview true



# # Register the namespaces
# echo "Register the namespaces"
# az provider register --namespace Microsoft.App
# az provider register --namespace Microsoft.OperationalInsights

# # Create resource group
# echo "Create resource group"
# az group create -n "$RESOURCE_GROUP" -l "$LOCATION" -o table

# echo "Create ACR_NAME: $ACR_NAME"
# az acr create -n "$ACR_NAME" -g "$RESOURCE_GROUP" --sku Basic


# # Build and Push the claims-status Image
# echo "Build and Push the claims-status Image"
# az acr build \
#   --registry $ACR_NAME \
#   --image claims-status:v1 \
#   --resource-group $RESOURCE_GROUP \
#   --file ./claims-status/Dockerfile \
#   ./claims-status



CLAIMS_STATUS_IMAGE=$ACR_NAME.azurecr.io/claims-status:v1
echo "Claims Status Image: $CLAIMS_STATUS_IMAGE"



# # Create a Log Analytics workspace and get the workspace ID and primary key
# echo "Create a Log Analytics workspace and get the workspace ID and primary key"
# LOG_ANALYTICS_NAME=${LOG_ANALYTICS_NAME:-claims-workspace}

# az monitor log-analytics workspace create \
#   --resource-group $RESOURCE_GROUP \
#   --workspace-name $LOG_ANALYTICS_NAME \
#   --location $LOCATION

# # Get the workspace ID
# WORKSPACE_ID=$(az monitor log-analytics workspace show \
#   --resource-group $RESOURCE_GROUP \
#   --workspace-name $LOG_ANALYTICS_NAME \
#   --query customerId \
#   --output tsv)

# # Get the primary key
# WORKSPACE_KEY=$(az monitor log-analytics workspace get-shared-keys \
#   --resource-group $RESOURCE_GROUP \
#   --workspace-name $LOG_ANALYTICS_NAME \
#   --query primarySharedKey \
#   --output tsv)

# echo "Log Analytics Workspace ID: $WORKSPACE_ID"
# echo "Log Analytics Primary Key: $WORKSPACE_KEY"

# # Create a Container Apps environment
# az containerapp env create -g "$RESOURCE_GROUP" -n "$ENVIRONMENT" -l "$LOCATION" --logs-workspace-id "$WORKSPACE_ID" --logs-workspace-key "$WORKSPACE_KEY"
# echo "Created Container Apps environment: $ENVIRONMENT"

# # Login to ACR
# echo "Logging in to Azure Container Registry..."
# az acr login --name $ACR_NAME --expose-token
# echo "Logged in to Azure Container Registry."

# echo "Claims Status Image: $CLAIMS_STATUS_IMAGE"

# # --- Deploy Claims Status ---
# echo "Deploying Claims Status container app..."
# CLAIMS_BACKEND_URL=$(az containerapp create \
#   --name $CLAIMS_STATUS_APP \
#   --resource-group $RESOURCE_GROUP \
#   --environment $ENVIRONMENT \
#   --image $CLAIMS_STATUS_IMAGE \
#   --target-port 3000 \
#   --registry-server $ACR_NAME.azurecr.io \
#   --env-vars "AZURE_OPENAI_HOST=$AZURE_OPENAI_HOST" \
#   --ingress external \
#   --min-replicas 1 \
#   --query "properties.configuration.ingress.fqdn" \
#   --output tsv)

  # --secret-env-vars "AZURE_OPENAI_KEY=AUpNAYE4yagd6jr4ASWUTpwCmTBylqhtGdD7D978M2stE9ay0LM9JQQJ99BJACYeBjFXJ3w3AAABACOGFuVR" \

CLAIMS_BACKEND_URL='https://claims-status-service.nicestone-be532051.eastus2.azurecontainerapps.io/'

echo "Claims Status FQDN: https://$CLAIMS_BACKEND_URL"

echo "Checking the subscriber logs:"
echo "    az containerapp logs show -n $CLAIMS_STATUS_APP  -g $RESOURCE_GROUP --follow --type console"

# --- APIM Configuration Variables ---
APIM_NAME="claims-apim-mihai-dev-003"
APIM_RESOURCE_GROUP=$RESOURCE_GROUP
APIM_LOCATION="eastus2"        # Choose your preferred Azure region
APIM_SKU="Consumption"         # Use Consumption or Developer SKU for cost-effectiveness # Alternative: "Basic", "Consumption", Standard or "Developer"
API_NAME="ClaimsAPI"

# --- Step 0: Ensure APIM Instance Exists ---
echo "Checking for APIM instance '$APIM_NAME'..."

if ! az apim show --name $APIM_NAME --resource-group $APIM_RESOURCE_GROUP --output none 2>/dev/null; then
    echo "APIM instance not found. Starting creation (This can take 30-40 minutes for Developer/Basic SKU)."
    
    # NOTE: Using 'Consumption' SKU here as it provisions quickly for testing. 
    # Use 'Developer' or 'Basic' for production features.
    az apim create \
        --name $APIM_NAME \
        --resource-group $APIM_RESOURCE_GROUP \
        --location $APIM_LOCATION \
        --publisher-email "admin@mihaistan.com" \
        --publisher-name "Mihai Stan" \
        --sku-name $APIM_SKU
    echo "APIM instance creation complete."
else
    echo "APIM instance already exists."
fi

# --- APIM Step 1: Create the API in APIM ---
echo "Creating Claims API in APIM and enabling Subscription Key Auth..."

# Create the main API and set the Container App as its service backend URL.
# Setting --subscription-required true enforces subscription-key auth globally for this API.
az apim api create \
    --resource-group $APIM_RESOURCE_GROUP \
    --service-name $APIM_NAME \
    --api-id $API_NAME \
    --path "claims" \
    --display-name "Claims Status API" \
    --service-url "https://$CLAIMS_BACKEND_URL" \
    --protocols Https \
    --subscription-required true

# --- APIM Step 2: Define Operations (Routes) ---

# A. GET /claims/{id} operation
echo "Creating GET /claims/{id} operation..."
az apim api operation create \
    --resource-group $APIM_RESOURCE_GROUP \
    --service-name $APIM_NAME \
    --api-id $API_NAME \
    --operation-id "GetClaimStatus" \
    --method GET \
    --url-template "/{id}" \
    --display-name "Get Claim Status" \
    --template-parameters name=id required=true type=string

# B. GET /claims operation (get all claims)
echo "Creating GET /claims operation..."
az apim api operation create \
    --resource-group $APIM_RESOURCE_GROUP \
    --service-name $APIM_NAME \
    --api-id $API_NAME \
    --operation-id "GetAllClaims" \
    --method GET \
    --url-template "/" \
    --display-name "Get All Claims"

# C. POST /claims/{id}/summarize operation (for Azure OpenAI call)
echo "Creating POST /claims/{id}/summarize operation..."
az apim api operation create \
    --resource-group $APIM_RESOURCE_GROUP \
    --service-name $APIM_NAME \
    --api-id $API_NAME \
    --operation-id "SummarizeClaim" \
    --method POST \
    --url-template "/{id}/summarize" \
    --display-name "Summarize Claim Notes (GenAI)" \
    --template-parameters name=id required=true type=string

# --- Step 4: Apply APIM Policies (Rate Limiting & Backend Forwarding) ---

# echo "Applying Rate Limit and Backend Service Policy to the entire Claims API..."

# # Define the policy XML using a 'here-document'
# CLAIMS_POLICY_XML=$(cat <<EOF
# <policies>
#     <inbound>
#         <base />
#         <!-- Rate Limiting Policy: Limits calls to 5 per 60 seconds, identified by the subscriber's key. -->
#         <rate-limit-by-key calls="5" renewal-period="60" counter-key="@(context.Subscription.Id)" />
#         <!-- Route traffic to the Container App FQDN -->
#         <set-backend-service base-url="https://$CLAIMS_BACKEND_URL" />
#     </inbound>
#     <backend>
#         <base />
#     </backend>
#     <outbound>
#         <base />
#     </outbound>
#     <on-error>
#         <base />
#     </on-error>
# </policies>
# EOF
# )

# # Apply the defined policy to the entire Claims API. This covers all operations.
# az apim api policy create \
#     --resource-group $APIM_RESOURCE_GROUP \
#     --service-name $APIM_NAME \
#     --api-id $API_NAME \
#     --xml-content "$CLAIMS_POLICY_XML" 





# # Save policy to a temporary file for better handling
# POLICY_FILE="/tmp/claims-policy-$$.xml"
# cat > "$POLICY_FILE" <<EOF
# <policies>
#     <inbound>
#         <base />
#         <!-- Rate Limiting Policy: Limits calls to 5 per 60 seconds, identified by the subscriber's key. -->
#         <rate-limit-by-key calls="5" renewal-period="60" counter-key="@(context.Subscription.Id)" />
#         <!-- Route traffic to the Container App FQDN -->
#         <set-backend-service base-url="https://$CLAIMS_BACKEND_URL" />
#     </inbound>
#     <backend>
#         <base />
#     </backend>
#     <outbound>
#         <base />
#     </outbound>
#     <on-error>
#         <base />
#     </on-error>
# </policies>
# EOF

# # Apply the policy using the correct CLI command
# az apim api policy create \
#     --resource-group $APIM_RESOURCE_GROUP \
#     --service-name $APIM_NAME \
#     --api-id $API_NAME \
#     --xml-file "$POLICY_FILE"

# # Clean up temporary file
# rm "$POLICY_FILE"





echo "Applying Rate Limit and Backend Service Policy to the entire Claims API..."

# Check Azure CLI version (fixed JMESPath query)
echo "Azure CLI version: $(az version --query '"azure-cli"' -o tsv)"

# Use REST API approach as it's more reliable
echo "Using REST API to apply APIM policy..."

# Get required Azure details
ACCESS_TOKEN=$(az account get-access-token --query accessToken --output tsv)
SUBSCRIPTION_ID=$(az account show --query id --output tsv)

# Create policy XML (escape quotes and newlines for JSON)
POLICY_XML=$(cat <<'EOF'
<policies>
    <inbound>
        <base />
        <rate-limit-by-key calls="5" renewal-period="60" counter-key="@(context.Subscription.Id)" />
        <set-backend-service base-url="https://BACKEND_URL_PLACEHOLDER" />
    </inbound>
    <backend>
        <base />
    </backend>
    <outbound>
        <base />
    </outbound>
    <on-error>
        <base />
    </on-error>
</policies>
EOF
)

# Replace placeholder with actual backend URL  
POLICY_XML="${POLICY_XML//BACKEND_URL_PLACEHOLDER/$CLAIMS_BACKEND_URL}"

# Check if jq is available, if not use alternative method
if command -v jq &> /dev/null; then
    # Escape for JSON using jq
    POLICY_JSON=$(echo "$POLICY_XML" | jq -Rs .)
else
    echo "jq not found, installing or using alternative JSON escaping..."
    
    # Manual JSON escaping (basic)
    POLICY_JSON=$(echo "$POLICY_XML" | sed 's/\\/\\\\/g; s/"/\\"/g; s/$/\\n/g' | tr -d '\n' | sed 's/\\n$//')
    POLICY_JSON="\"$POLICY_JSON\""
fi

# Apply policy using REST API
echo "Applying policy to API: $API_NAME"
RESPONSE=$(curl -s -w "%{http_code}" -X PUT \
    "https://management.azure.com/subscriptions/$SUBSCRIPTION_ID/resourceGroups/$APIM_RESOURCE_GROUP/providers/Microsoft.ApiManagement/service/$APIM_NAME/apis/$API_NAME/policies/policy?api-version=2024-05-01" \
    -H "Authorization: Bearer $ACCESS_TOKEN" \
    -H "Content-Type: application/json" \
    -d "{
        \"properties\": {
            \"value\": $POLICY_JSON,
            \"format\": \"xml\"
        }
    }")

# Extract HTTP status code
HTTP_CODE="${RESPONSE: -3}"
RESPONSE_BODY="${RESPONSE%???}"

if [[ "$HTTP_CODE" =~ ^(200|201)$ ]]; then
    echo "✅ APIM policy applied successfully!"
else
    echo "❌ Failed to apply APIM policy. HTTP Code: $HTTP_CODE"
    echo "Response Body: $RESPONSE_BODY"
    
    # Try to show more detailed error information
    if command -v jq &> /dev/null && [[ -n "$RESPONSE_BODY" ]]; then
        echo "Error details:"
        echo "$RESPONSE_BODY" | jq '.' 2>/dev/null || echo "$RESPONSE_BODY"
    fi
fi

# Verify policy was applied (only if jq is available)
if command -v jq &> /dev/null; then
    echo "Verifying policy application..."
    VERIFY_RESPONSE=$(curl -s -H "Authorization: Bearer $ACCESS_TOKEN" \
        "https://management.azure.com/subscriptions/$SUBSCRIPTION_ID/resourceGroups/$APIM_RESOURCE_GROUP/providers/Microsoft.ApiManagement/service/$APIM_NAME/apis/$API_NAME/policies/policy?api-version=2024-05-01")

    if echo "$VERIFY_RESPONSE" | jq -e '.properties.value' > /dev/null 2>&1; then
        echo "✅ Policy verification successful"
    else
        echo "⚠️  Policy verification failed or policy not found"
    fi
else
    echo "⚠️  Skipping policy verification (jq not available)"
fi

echo "APIM configuration complete. The Claims API is now secured and rate-limited."

