resource "azurerm_user_assigned_identity" "this" {
  name                = "MI-${var.environment}-${var.prefix}"
  location            = var.location
  resource_group_name = var.resource_group_name
}
