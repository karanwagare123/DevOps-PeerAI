data "azurerm_client_config" "current" {}

resource "azurerm_key_vault" "this" {
name = "AKV-${var.environment}-${var.prefix}"
location = var.location
resource_group_name = var.resource_group_name
tenant_id = data.azurerm_client_config.current.tenant_id
sku_name = "standard"
enable_rbac_authorization = true
purge_protection_enabled = true
soft_delete_retention_days = 7
}



resource "azurerm_role_assignment" "app_secrets" {
  scope                = azurerm_key_vault.this.id
  role_definition_name = "Key Vault Secrets User"
  principal_id         = var.app_identity_principal_id
}


resource "azurerm_role_assignment" "admin_spn" {
  scope                = azurerm_key_vault.this.id
  role_definition_name = "Key Vault Secrets User"
  principal_id         = "9be140e1-7e4a-4344-99d9-c29d7dded67e"
}

resource "azurerm_monitor_diagnostic_setting" "kv_logs" {
  name                       = "kv-logs"
  target_resource_id         = azurerm_key_vault.this.id
  log_analytics_workspace_id = var.log_analytics_workspace_id

  enabled_log {
    category = "AuditEvent"
  }

  metric {
    category = "AllMetrics"
    enabled  = true
  }
}