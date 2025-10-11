output "nginx_url" {
  description = "The URL of the NGINX service."
  value       = "http://${azurerm_public_ip.this.ip_address}:${var.nginx_port}"
}