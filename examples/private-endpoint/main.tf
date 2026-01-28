provider "azurerm" {
  features {}
}

resource "azurerm_resource_group" "example" {
  name     = "rg-openai-private"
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

module "azure_openai" {
  source = "../.."

  name                = "openai-private-example"
  location            = azurerm_resource_group.example.location
  resource_group_name = azurerm_resource_group.example.name
  sku_name            = "S0"

  public_network_access_enabled      = false
  outbound_network_access_restricted = true

  network_acls = {
    default_action = "Deny"
    ip_rules       = []
    subnet_id      = azurerm_subnet.openai.id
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
      scale_capacity = 10
    }
  ]

  tags = {
    Environment = "Production"
    Example     = "PrivateEndpoint"
  }
}

output "openai_endpoint" {
  value = module.azure_openai.endpoint
}

output "private_endpoint_ip" {
  value = module.azure_openai.private_endpoint_ip_address
}
