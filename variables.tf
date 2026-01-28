variable "name" {
  description = "The name of the Cognitive Services account for OpenAI"
  type        = string
}

variable "location" {
  description = "The Azure region where the OpenAI resource should be created"
  type        = string
}

variable "resource_group_name" {
  description = "The name of the resource group in which to create the OpenAI resource"
  type        = string
}

variable "sku_name" {
  description = "The SKU name of the Cognitive Services account (e.g., S0)"
  type        = string
  default     = "S0"
}

variable "custom_subdomain_name" {
  description = "The custom subdomain name for the Cognitive Services account. If not provided, the name will be used"
  type        = string
  default     = ""
}

variable "public_network_access_enabled" {
  description = "Whether public network access is allowed for the Cognitive Services account"
  type        = bool
  default     = true
}

variable "outbound_network_access_restricted" {
  description = "Whether outbound network access should be restricted"
  type        = bool
  default     = false
}

variable "identity_type" {
  description = "The type of Managed Identity which should be assigned to the Cognitive Services account. Possible values are SystemAssigned, UserAssigned, SystemAssigned, UserAssigned"
  type        = string
  default     = "SystemAssigned"
  validation {
    condition     = can(regex("^(SystemAssigned|UserAssigned|SystemAssigned, UserAssigned)$", var.identity_type))
    error_message = "Identity type must be one of: SystemAssigned, UserAssigned, or 'SystemAssigned, UserAssigned'"
  }
}

variable "identity_ids" {
  description = "A list of User Assigned Managed Identity IDs to be assigned to this Cognitive Services account. Required when identity_type is UserAssigned or SystemAssigned, UserAssigned"
  type        = list(string)
  default     = []
}

variable "network_acls" {
  description = "Network ACLs configuration for the Cognitive Services account"
  type = object({
    default_action                       = string
    ip_rules                             = optional(list(string), [])
    subnet_id                            = string
    ignore_missing_vnet_service_endpoint = optional(bool, false)
  })
  default = null
}

variable "deployments" {
  description = "List of model deployments to create"
  type = list(object({
    name            = string
    model_format    = string
    model_name      = string
    model_version   = string
    scale_type      = string
    scale_capacity  = optional(number, 1)
    rai_policy_name = optional(string, null)
  }))
  default = []
}

variable "cognitive_services_openai_user_principals" {
  description = "List of principal IDs to assign the Cognitive Services OpenAI User role"
  type        = list(string)
  default     = []
}

variable "cognitive_services_openai_contributor_principals" {
  description = "List of principal IDs to assign the Cognitive Services OpenAI Contributor role"
  type        = list(string)
  default     = []
}

variable "private_endpoint_enabled" {
  description = "Whether to create a private endpoint for the OpenAI resource"
  type        = bool
  default     = false
}

variable "private_endpoint_subnet_id" {
  description = "The subnet ID where the private endpoint should be created. Required when private_endpoint_enabled is true"
  type        = string
  default     = null
}

variable "private_dns_zone_ids" {
  description = "List of private DNS zone IDs to associate with the private endpoint"
  type        = list(string)
  default     = null
}

variable "tags" {
  description = "A mapping of tags to assign to the resources"
  type        = map(string)
  default     = {}
}
