output "storage_account_name" {
  description = "Storage Account Name"
  value       = azurerm_storage_account.main.name
}

output "storage_account_id" {
  description = "Storage Account Resource ID"
  value       = azurerm_storage_account.main.id
}

output "primary_blob_endpoint" {
  description = "Primary Blob Endpoint"
  value       = azurerm_storage_account.main.primary_blob_endpoint
}
