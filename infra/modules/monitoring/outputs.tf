output "workspace_name" {
  description = "Nome del workspace Log Analytics."
  value       = azurerm_log_analytics_workspace.main.name
}

output "application_insights_name" {
  description = "Nome della risorsa Application Insights."
  value       = azurerm_application_insights.main.name
}
