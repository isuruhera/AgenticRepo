output "application_insights_connection_string" {
  description = "Application Insights connection string"
  sensitive   = true
  value       = module.application_insights.connection_string
}

output "function_app_hostname" {
  description = "Default hostname of the Function App"
  value       = module.function_app.hostname
}

output "function_app_principal_id" {
  description = "Object ID of the Function App system-assigned managed identity"
  value       = module.function_app.principal_id
}

output "key_vault_uri" {
  description = "URI of the Key Vault"
  value       = module.key_vault.uri
}

output "resource_group_name" {
  description = "Name of the provisioned resource group"
  value       = module.resource_group.name
}

output "service_bus_namespace_name" {
  description = "Name of the Service Bus namespace"
  value       = module.service_bus.namespace_name
}

output "storage_account_name" {
  description = "Name of the storage account"
  value       = module.storage.name
}
