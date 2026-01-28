provider "azurerm" {
  features {}
}

data "azurerm_client_config" "current" {}

resource "azurerm_resource_group" "example" {
  name     = "rg-openai-complete"
  location = "eastus"
}

resource "azurerm_virtual_network" "example" {
  name                = "vnet-openai"
  address_space       = ["10.0.0.0/16"]
  location            = azurerm_resource_group.example.location
  resource_group_name = azurerm_resource_group.example.name
}

resource "azurerm_subnet" "openai" {
  name                 = "snet-openai"
  resource_group_name  = azurerm_resource_group.example.name
  virtual_network_name = azurerm_virtual_network.example.name
  address_prefixes     = ["10.0.1.0/24"]

  service_endpoints = ["Microsoft.CognitiveServices"]
}

resource "azurerm_subnet" "private_endpoint" {
  name                 = "snet-private-endpoint"
  resource_group_name  = azurerm_resource_group.example.name
  virtual_network_name = azurerm_virtual_network.example.name
  address_prefixes     = ["10.0.2.0/24"]
}

resource "azurerm_private_dns_zone" "openai" {
  name                = "privatelink.openai.azure.com"
  resource_group_name = azurerm_resource_group.example.name
}

resource "azurerm_private_dns_zone_virtual_network_link" "openai" {
  name                  = "vnet-link"
  resource_group_name   = azurerm_resource_group.example.name
  private_dns_zone_name = azurerm_private_dns_zone.openai.name
  virtual_network_id    = azurerm_virtual_network.example.id
}

resource "azurerm_user_assigned_identity" "openai" {
  name                = "id-openai"
  resource_group_name = azurerm_resource_group.example.name
  location            = azurerm_resource_group.example.location
}

module "azure_openai" {
  source = "../.."

  name                = "openai-complete-example"
  location            = azurerm_resource_group.example.location
  resource_group_name = azurerm_resource_group.example.name
  sku_name            = "S0"

  custom_subdomain_name = "my-custom-openai-subdomain"

  public_network_access_enabled      = false
  outbound_network_access_restricted = true

  identity_type = "SystemAssigned, UserAssigned"
  identity_ids  = [azurerm_user_assigned_identity.openai.id]

  network_acls = {
    default_action                       = "Deny"
    ip_rules                             = ["203.0.113.0/24"]
    subnet_id                            = azurerm_subnet.openai.id
    ignore_missing_vnet_service_endpoint = false
  }

  private_endpoint_enabled   = true
  private_endpoint_subnet_id = azurerm_subnet.private_endpoint.id
  private_dns_zone_ids       = [azurerm_private_dns_zone.openai.id]

  deployments = [
    {
      name           = "gpt-4"
      model_format   = "OpenAI"
      model_name     = "gpt-4"
      model_version  = "0613"
      scale_type     = "Standard"
      scale_capacity = 20
    },
    {
      name           = "gpt-35-turbo"
      model_format   = "OpenAI"
      model_name     = "gpt-35-turbo"
      model_version  = "0613"
      scale_type     = "Standard"
      scale_capacity = 30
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

  cognitive_services_openai_user_principals = [
    data.azurerm_client_config.current.object_id
  ]

  tags = {
    Environment = "Production"
    Example     = "Complete"
    ManagedBy   = "Terraform"
  }
}

output "openai_endpoint" {
  value = module.azure_openai.endpoint
}

output "openai_id" {
  value = module.azure_openai.id
}

output "system_identity_principal_id" {
  value = module.azure_openai.identity_principal_id
}

output "deployments" {
  value = module.azure_openai.deployments
}

output "private_endpoint_ip" {
  value = module.azure_openai.private_endpoint_ip_address
}
