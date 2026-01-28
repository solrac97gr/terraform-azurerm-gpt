provider "azurerm" {
  features {}
}

resource "azurerm_resource_group" "example" {
  name     = "rg-openai-example"
  location = "eastus"
}

module "azure_openai" {
  source = "../.."

  name                = "openai-basic-example"
  location            = azurerm_resource_group.example.location
  resource_group_name = azurerm_resource_group.example.name
  sku_name            = "S0"

  deployments = [
    {
      name           = "gpt-4o-mini"
      model_format   = "OpenAI"
      model_name     = "gpt-4o-mini"
      model_version  = "2024-07-18"
      scale_type     = "GlobalStandard"
      scale_capacity = 10
    }
  ]

  tags = {
    Environment = "Development"
    Example     = "Basic"
  }
}

output "openai_endpoint" {
  value = module.azure_openai.endpoint
}

output "openai_id" {
  value = module.azure_openai.id
}
