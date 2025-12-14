output "id" {
  description = "Managed Identity Resource ID"
  value       = azurerm_user_assigned_identity.this.id
}

output "principal_id" {
  description = "Managed Identity Principal ID"
  value       = azurerm_user_assigned_identity.this.principal_id
}
