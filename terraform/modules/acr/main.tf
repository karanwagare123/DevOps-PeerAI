resource "azurerm_container_registry" "this" {
name = "ACR${var.environment}${var.prefix}"
resource_group_name = var.resource_group_name
location = var.location
sku = "Premium"
admin_enabled = false
}

resource "azurerm_management_lock" "acr_lock" {
  name       = "acr-delete-lock"
  scope      = azurerm_container_registry.this.id
  lock_level = "CanNotDelete"
  notes      = "Prevent accidental deletion of ACR"
}