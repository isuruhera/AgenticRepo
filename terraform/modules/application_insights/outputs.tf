output "connection_string" {
  description = "Application Insights connection string"
  sensitive   = true
  value       = azurerm_application_insights.main.connection_string
}

output "instrumentation_key" {
  description = "Application Insights instrumentation key"
  sensitive   = true
  value       = azurerm_application_insights.main.instrumentation_key
}
