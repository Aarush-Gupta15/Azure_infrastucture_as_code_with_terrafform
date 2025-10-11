output "lb_ip" {
  description = "The public IP of the Load Balancer."
  value       = azurerm_public_ip.this.ip_address
}

output "backend_pool_id" {
  description = "The ID of the backend address pool."
  value       = azurerm_lb_backend_address_pool.this.id
}