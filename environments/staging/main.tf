module "networking" {
  source              = "../../modules/networking"
  resource_group_name = "staging-rg"
  location            = "East US"
  vnet_name           = "staging-vnet"
  vnet_cidr           = var.vnet_cidr
  subnet_name         = "staging-subnet"
  subnet_cidr         = "10.3.1.0/24"
}

module "nginx" {
  source              = "../../modules/nginx"
  resource_group_name = "staging-rg"
  location            = "East US"
  subnet_id           = module.networking.subnet_id
  vm_size             = var.vm_size
  admin_username      = "azureuser"
  admin_password      = "P@ssw0rd1234!"
  nginx_port          = var.nginx_port
}

module "compute" {
  source              = "../../modules/compute"
  resource_group_name = "staging-rg"
  location            = "East US"
  vnet_name           = module.networking.vnet_name
  vnet_cidr           = module.networking.vnet_cidr
  subnet_name         = module.networking.subnet_name
  subnet_cidr         = module.networking.subnet_cidr
  nic_name            = "staging-nic"
  vm_name             = "staging-vm"
  vm_size             = var.vm_size
  admin_username      = "azureuser"
  admin_password      = "P@ssw0rd1234!"
}

module "loadbalancer" {
  source              = "../../modules/loadbalancer"
  resource_group_name = "staging-rg"
  location            = "East US"
  lb_name             = var.lb_name
  probe_port          = var.nginx_port
  frontend_port       = var.nginx_port
  backend_port        = var.nginx_port
  backend_nic_ids     = [module.nginx.nginx_nic_id]
}
