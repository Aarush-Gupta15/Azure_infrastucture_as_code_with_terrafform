variable "vnet_cidr" {
  description = "The CIDR block for the Virtual Network."
  type        = string
  default     = "10.3.0.0/16"
}

variable "vm_size" {
  description = "The size of the Virtual Machine."
  type        = string
  default     = "Standard_B1s"
}

variable "lb_name" {
  description = "The name of the Load Balancer."
  type        = string
  default     = "staging-lb"
}

variable "nginx_port" {
  description = "The port for the NGINX service."
  type        = number
  default     = 8080
}
