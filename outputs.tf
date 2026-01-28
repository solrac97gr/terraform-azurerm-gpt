output "id" {
  description = "The ID of the Cognitive Services account"
  value       = azurerm_cognitive_account.openai.id
}

output "name" {
  description = "The name of the Cognitive Services account"
  value       = azurerm_cognitive_account.openai.name
}

output "endpoint" {
  description = "The endpoint used to connect to the Cognitive Services account"
  value       = azurerm_cognitive_account.openai.endpoint
}

output "primary_access_key" {
  description = "The primary access key for the Cognitive Services account"
  value       = azurerm_cognitive_account.openai.primary_access_key
  sensitive   = true
}

output "secondary_access_key" {
  description = "The secondary access key for the Cognitive Services account"
  value       = azurerm_cognitive_account.openai.secondary_access_key
  sensitive   = true
}

output "identity_principal_id" {
  description = "The Principal ID associated with the Managed Identity"
  value       = try(azurerm_cognitive_account.openai.identity[0].principal_id, null)
}

output "identity_tenant_id" {
  description = "The Tenant ID associated with the Managed Identity"
  value       = try(azurerm_cognitive_account.openai.identity[0].tenant_id, null)
}

output "deployments" {
  description = "Map of deployed models with their details"
  value = {
    for k, v in azurerm_cognitive_deployment.deployment : k => {
      id   = v.id
      name = v.name
    }
  }
}

output "private_endpoint_id" {
  description = "The ID of the private endpoint"
  value       = try(azurerm_private_endpoint.openai[0].id, null)
}

output "private_endpoint_ip_address" {
  description = "The private IP address associated with the private endpoint"
  value       = try(azurerm_private_endpoint.openai[0].private_service_connection[0].private_ip_address, null)
}
