output "vm_id" {
  value = module.compute.vm_id
}

output "lb_ip" {
  value = module.loadbalancer.lb_ip
}

output "vnet_id" {
  value = module.networking.vnet_id
}

output "nginx_url" {
  value = module.nginx.nginx_url
}
