variable "key_vault_name" {
  description = "Name of the Key Vault."
  type        = string
}

variable "location" {
  description = "Azure region."
  type        = string
}

variable "resource_group_name" {
  description = "Resource group for Key Vault."
  type        = string
}

variable "tenant_id" {
  description = "Azure tenant ID."
  type        = string
}

variable "terraform_user_object_id" {
  description = "Object ID of the Terraform user."
  type        = string
}

variable "certificate_name" {
  description = "Name of the certificate."
  type        = string
}

variable "certificate_subject" {
  description = "Subject for the certificate."
  type        = string
  default     = "CN=example.com"
}
