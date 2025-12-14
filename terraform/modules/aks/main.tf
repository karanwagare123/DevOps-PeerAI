resource "azurerm_kubernetes_cluster" "this" {
name = "AKS-${var.environment}-${var.prefix}"
location = var.location
resource_group_name = var.resource_group_name
dns_prefix = "aksprod"


default_node_pool {
name = "system"
node_count = var.node_count
vm_size = var.vm_size
vnet_subnet_id = var.subnet_id
}


identity { type = "SystemAssigned" }


role_based_access_control_enabled = true


oms_agent {
log_analytics_workspace_id = var.log_analytics_workspace_id
}

key_vault_secrets_provider {
    secret_rotation_enabled  = true

}

network_profile {
network_plugin = "azure"
network_policy = "azure"
}
}


resource "azurerm_role_assignment" "acr_pull" {
scope = var.acr_id
role_definition_name = "AcrPull"
principal_id = azurerm_kubernetes_cluster.this.kubelet_identity[0].object_id
}