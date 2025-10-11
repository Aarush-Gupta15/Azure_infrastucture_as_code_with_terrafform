output "key_vault_id" {
  value = azurerm_key_vault.this.id
}

output "certificate_secret_id" {
  value = azurerm_key_vault_certificate.this.secret_id
}
