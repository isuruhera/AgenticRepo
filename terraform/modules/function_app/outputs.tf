output "hostname" {
  description = "Default hostname of the Function App"
  value       = azurerm_linux_function_app.main.default_hostname
}

output "id" {
  description = "Resource ID of the Function App"
  value       = azurerm_linux_function_app.main.id
}

output "principal_id" {
  description = "Object ID of the Function App system-assigned managed identity"
  value       = azurerm_linux_function_app.main.identity[0].principal_id
}
