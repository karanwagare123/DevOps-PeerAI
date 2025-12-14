resource "azurerm_resource_group" "this" {
name = "RG-${var.environment}-${var.prefix}"
location = var.location
  tags = {
    environment = "${var.environment}"
  }
}