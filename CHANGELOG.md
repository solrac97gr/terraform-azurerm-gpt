# Changelog

All notable changes to this project will be documented in this file.

The format is based on [Keep a Changelog](https://keepachangelog.com/en/1.0.0/),
and this project adheres to [Semantic Versioning](https://semver.org/spec/v2.0.0.html).

## [1.0.0] - 2026-01-28

### Added
- Initial release of Azure OpenAI Terraform module
- Support for Azure Cognitive Services (OpenAI) deployment
- Multiple model deployment capability (GPT-4, GPT-3.5-Turbo, embeddings, DALL-E)
- Network ACLs and VNet integration
- Private Endpoint support with Private DNS zones
- Managed Identity support (System and User Assigned)
- RBAC role assignments (Cognitive Services OpenAI User/Contributor)
- Flexible scaling options with SKU configuration
- Custom subdomain configuration
- Comprehensive examples (basic, private-endpoint, complete)
- Full documentation and README

### Features
- `azurerm_cognitive_account` resource for OpenAI
- `azurerm_cognitive_deployment` resource for model deployments
- `azurerm_role_assignment` for RBAC
- `azurerm_private_endpoint` for secure connectivity
- Outputs for endpoint, keys, identity, and deployment information

### Requirements
- Terraform >= 1.5.0
- AzureRM Provider >= 3.80.0
