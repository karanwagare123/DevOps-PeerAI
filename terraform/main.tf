module "rg" {
source = "./modules/resource-group"
prefix = var.project
environment = var.environment
location = var.location
}


module "network" {
source = "./modules/network"
resource_group_name = module.rg.name
location = var.location
prefix = var.project
environment = var.environment
}


module "acr" {
source = "./modules/acr"
resource_group_name = module.rg.name
location = var.location
prefix = var.project
environment = var.environment
}


module "log_analytics" {
source = "./modules/log-analytics"
resource_group_name = module.rg.name
location = var.location
prefix = var.project
environment = var.environment
}


module "keyvault" {
source = "./modules/keyvault"
resource_group_name = module.rg.name
location = var.location
app_identity_principal_id = module.app_identity.principal_id
prefix = var.project
environment = var.environment
log_analytics_workspace_id= module.log_analytics.id
}


module "aks" {
source = "./modules/aks"
resource_group_name = module.rg.name
location = var.location
prefix = var.project
environment = var.environment
subnet_id = module.network.aks_subnet_id
log_analytics_workspace_id= module.log_analytics.id
acr_id = module.acr.id
node_count = var.node_count
vm_size = var.vm_size
}


module "app_identity" {
  source              = "./modules/identity"
  prefix = var.project
  environment = var.environment
  resource_group_name = module.rg.name
  location            = var.location
}

