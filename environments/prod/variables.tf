variable "tenant_id" {
  description = "Azure tenant ID."
  type        = string
}

variable "terraform_user_object_id" {
  description = "Object ID of the Terraform user."
  type        = string
}

variable "vnet_cidr" {
  description = "The CIDR block for the Virtual Network."
  type        = string
  default     = "10.2.0.0/16"
}

variable "vm_size" {
  description = "The size of the Virtual Machine."
  type        = string
  default     = "Standard_B2s"
}

variable "lb_name" {
  description = "The name of the Load Balancer."
  type        = string
  default     = "prod-lb"
}

variable "nginx_port" {
  description = "The port for the NGINX service."
  type        = number
  default     = 80
}