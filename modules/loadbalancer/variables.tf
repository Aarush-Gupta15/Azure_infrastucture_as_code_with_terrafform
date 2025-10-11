variable "resource_group_name" {
  description = "Name of the resource group."
  type        = string
}

variable "location" {
  description = "Azure region."
  type        = string
}

variable "lb_name" {
  description = "The name of the Load Balancer."
  type        = string
  default     = "example-lb"
}

variable "probe_port" {
  description = "Port for health probe."
  type        = number
  default     = 80
}

variable "frontend_port" {
  description = "Frontend port for LB rule."
  type        = number
  default     = 80
}

variable "backend_port" {
  description = "Backend port for LB rule."
  type        = number
  default     = 80
}

variable "backend_nic_ids" {
  description = "List of NIC IDs to register as backend pool members."
  type        = list(string)
}