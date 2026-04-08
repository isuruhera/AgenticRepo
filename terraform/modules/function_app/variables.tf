variable "application_insights_connection_string" {
  description = "Application Insights connection string for telemetry"
  sensitive   = true
  type        = string
}

variable "key_vault_id" {
  description = "Resource ID of the Key Vault to grant secrets read access"
  type        = string
}

variable "location" {
  description = "Azure region for the Function App and service plan"
  type        = string
}

variable "name" {
  description = "Name of the Function App (must start with apf-)"
  type        = string
}

variable "resource_group_name" {
  description = "Name of the resource group"
  type        = string
}

variable "runtime_stack" {
  description = "Language runtime stack (node, dotnet-isolated, python, java)"
  type        = string
  default     = "node"
}

variable "runtime_version" {
  description = "Version of the language runtime (e.g. 22 for Node, 8.0 for .NET)"
  type        = string
  default     = "22"
}

variable "service_bus_namespace_name" {
  description = "Name of the Service Bus namespace used to build the connection FQDN"
  type        = string
}

variable "service_bus_queue_id" {
  description = "Resource ID of the Service Bus queue to grant sender access"
  type        = string
}

variable "storage_account_id" {
  description = "Resource ID of the storage account used for RBAC scope"
  type        = string
}

variable "storage_account_name" {
  description = "Name of the storage account used for the function host runtime"
  type        = string
}

variable "tags" {
  description = "Tags to apply to all resources in this module"
  type        = map(string)
  default     = {}
}
