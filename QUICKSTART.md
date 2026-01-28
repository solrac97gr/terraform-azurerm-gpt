# Quick Start Guide

This guide will help you deploy Azure OpenAI using this Terraform module.

## Prerequisites

1. **Azure Subscription** - You need an active Azure subscription
2. **Terraform** - Install Terraform >= 1.5.0
3. **Azure CLI** - Install and authenticate with Azure CLI
4. **Azure OpenAI Access** - Request access to Azure OpenAI if you haven't already

## Step 1: Authenticate with Azure

```bash
az login
az account set --subscription "YOUR_SUBSCRIPTION_ID"
```

## Step 2: Create a Resource Group (if needed)

```bash
az group create --name rg-openai-demo --location eastus
```

## Step 3: Create Your Configuration

Create a new directory and add a `main.tf` file:

```hcl
terraform {
  required_version = ">= 1.5.0"

  required_providers {
    azurerm = {
      source  = "hashicorp/azurerm"
      version = "~> 3.80"
    }
  }
}

provider "azurerm" {
  features {}
}

module "azure_openai" {
  source = "github.com/YOUR_USERNAME/terraform-azurerm-gpt"

  name                = "my-openai-service"
  location            = "eastus"
  resource_group_name = "rg-openai-demo"
  sku_name            = "S0"

  deployments = [
    {
      name           = "gpt-35-turbo"
      model_format   = "OpenAI"
      model_name     = "gpt-35-turbo"
      model_version  = "0613"
      scale_type     = "Standard"
      scale_capacity = 10
    }
  ]

  tags = {
    Environment = "Demo"
    ManagedBy   = "Terraform"
  }
}

output "openai_endpoint" {
  value = module.azure_openai.endpoint
}

output "openai_name" {
  value = module.azure_openai.name
}
```

## Step 4: Initialize and Apply

```bash
# Initialize Terraform
terraform init

# Review the plan
terraform plan

# Apply the configuration
terraform apply
```

## Step 5: Get Your API Key

After deployment, retrieve your API key:

```bash
# Using Terraform output (sensitive)
terraform output -raw primary_access_key

# Or using Azure CLI
az cognitiveservices account keys list \
  --name my-openai-service \
  --resource-group rg-openai-demo
```

## Step 6: Test Your Deployment

Use the endpoint and key to make an API call:

```bash
ENDPOINT=$(terraform output -raw openai_endpoint)
API_KEY=$(az cognitiveservices account keys list \
  --name my-openai-service \
  --resource-group rg-openai-demo \
  --query "key1" -o tsv)

curl "$ENDPOINT/openai/deployments/gpt-35-turbo/chat/completions?api-version=2024-02-15-preview" \
  -H "Content-Type: application/json" \
  -H "api-key: $API_KEY" \
  -d '{
    "messages": [
      {"role": "system", "content": "You are a helpful assistant."},
      {"role": "user", "content": "Hello, how are you?"}
    ]
  }'
```

## Common Scenarios

### Deploy Multiple Models

```hcl
deployments = [
  {
    name           = "gpt-4"
    model_format   = "OpenAI"
    model_name     = "gpt-4"
    model_version  = "0613"
    scale_type     = "Standard"
    scale_capacity = 10
  },
  {
    name           = "gpt-35-turbo"
    model_format   = "OpenAI"
    model_name     = "gpt-35-turbo"
    model_version  = "0613"
    scale_type     = "Standard"
    scale_capacity = 20
  },
  {
    name           = "text-embedding-ada-002"
    model_format   = "OpenAI"
    model_name     = "text-embedding-ada-002"
    model_version  = "2"
    scale_type     = "Standard"
    scale_capacity = 10
  }
]
```

### Add Network Security

```hcl
public_network_access_enabled = false

network_acls = {
  default_action = "Deny"
  ip_rules       = ["YOUR_IP_ADDRESS/32"]
  subnet_id      = azurerm_subnet.openai.id
}
```

### Enable Private Endpoint

See the [Private Endpoint Example](examples/private-endpoint/main.tf) for a complete setup.

## Cleanup

To destroy all resources:

```bash
terraform destroy
```

## Available Regions

Azure OpenAI is available in limited regions:
- East US
- East US 2
- South Central US
- West Europe
- France Central
- UK South
- Sweden Central
- Switzerland North

Check [Azure OpenAI regions](https://learn.microsoft.com/azure/ai-services/openai/concepts/models#model-summary-table-and-region-availability) for the latest availability.

## Next Steps

- Review the [Complete Example](examples/complete/main.tf) for advanced features
- Check the [README](README.md) for detailed documentation
- Explore different model deployments
- Set up monitoring and logging

## Troubleshooting

### "Resource provider not registered"
```bash
az provider register --namespace Microsoft.CognitiveServices
```

### "Quota exceeded"
Request a quota increase in the Azure Portal under your Cognitive Services resource.

### "Region not available"
Use a different region from the list above.

## Support

For issues and questions:
- Open an issue on GitHub
- Check the [Contributing Guide](CONTRIBUTING.md)
- Review Azure OpenAI documentation
