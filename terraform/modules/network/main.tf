resource "azurerm_virtual_network" "this" {
name = "VNET-${var.environment}-${var.prefix}"
location = var.location
resource_group_name = var.resource_group_name
address_space = ["10.10.0.0/20"]
}


resource "azurerm_network_security_group" "aks" {
name = "NSG-${var.environment}-${var.prefix}"
location = var.location
resource_group_name = var.resource_group_name


security_rule {
name = "Allow-Kube-API"
priority = 100
direction = "Inbound"
access = "Allow"
protocol = "Tcp"
source_port_range = "*"
destination_port_range = "443"
source_address_prefix = "Internet"
destination_address_prefix = "*"
}


security_rule {
name = "Allow-Node-to-Node"
priority = 110
direction = "Inbound"
access = "Allow"
protocol = "*"
source_port_range = "*"
destination_port_range = "*"
source_address_prefix = "VirtualNetwork"
destination_address_prefix = "VirtualNetwork"
}
}


resource "azurerm_subnet" "aks" {
name = "SNET-${var.environment}-${var.prefix}"
resource_group_name = var.resource_group_name
virtual_network_name = azurerm_virtual_network.this.name
address_prefixes = ["10.10.0.0/21"]
}


resource "azurerm_subnet_network_security_group_association" "aks" {
subnet_id = azurerm_subnet.aks.id
network_security_group_id = azurerm_network_security_group.aks.id
}