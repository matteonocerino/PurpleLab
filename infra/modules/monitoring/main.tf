# Archivio centrale dei log, interrogabile in KQL.
resource "azurerm_log_analytics_workspace" "main" {
  name                = "log-${var.project_name}"
  resource_group_name = var.resource_group_name
  location            = var.location
  sku                 = "PerGB2018" # a consumo
  retention_in_days   = 30
  daily_quota_gb      = var.daily_quota_gb
  tags                = var.tags
}

# Telemetria dell'applicazione. Con workspace_id i dati finiscono nello stesso
# workspace, quindi una query può incrociarli con i log di piattaforma.
resource "azurerm_application_insights" "main" {
  name                = "appi-${var.project_name}"
  resource_group_name = var.resource_group_name
  location            = var.location
  workspace_id        = azurerm_log_analytics_workspace.main.id
  application_type    = "web"
  tags                = var.tags
}
