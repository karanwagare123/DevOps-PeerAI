variable "resource_group_name" {}
variable "location" {}
variable "environment" {}
variable "prefix" {}
variable "log_analytics_workspace_id" {}
variable "app_identity_principal_id" {
  description = "Principal ID of application managed identity"
}