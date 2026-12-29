output "resource_group_name" {
  description = "Nome del resource group."
  value       = azurerm_resource_group.main.name
}

output "log_analytics_workspace_name" {
  description = "Nome del workspace Log Analytics."
  value       = module.monitoring.workspace_name
}

output "application_insights_name" {
  description = "Nome della risorsa Application Insights."
  value       = module.monitoring.application_insights_name
}
