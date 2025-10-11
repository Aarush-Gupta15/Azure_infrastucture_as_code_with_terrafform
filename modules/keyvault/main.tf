resource "azurerm_key_vault" "this" {
  name                        = var.key_vault_name
  location                    = var.location
  resource_group_name         = var.resource_group_name
  tenant_id                   = var.tenant_id
  sku_name                    = "standard"

  access_policy {
    tenant_id = var.tenant_id
    object_id = var.terraform_user_object_id
    secret_permissions = ["get", "list", "set", "delete"]
    certificate_permissions = ["get", "list", "create", "delete", "import"]
  }
}

resource "azurerm_key_vault_certificate" "this" {
  name         = var.certificate_name
  key_vault_id = azurerm_key_vault.this.id

  certificate_policy {
    issuer_parameters {
      name = "Self"
    }
    key_properties {
      exportable = true
      key_size   = 2048
      key_type   = "RSA"
      reuse_key  = true
    }
    secret_properties {
      content_type = "application/x-pkcs12"
    }
    x509_certificate_properties {
      subject            = var.certificate_subject
      validity_in_months = 12
      ekus               = ["1.3.6.1.5.5.7.3.1"]
    }
  }
}
