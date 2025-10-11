module "networking" {
  source              = "../../modules/networking"
  resource_group_name = "prod-rg"
  location            = "East US"
  vnet_name           = "prod-vnet"
  vnet_cidr           = var.vnet_cidr
  subnet_name         = "prod-subnet"
  subnet_cidr         = "10.2.1.0/24"
}

module "nginx" {
  source              = "../../modules/nginx"
  resource_group_name = "prod-rg"
  location            = "East US"
  subnet_id           = module.networking.subnet_id
  vm_size             = var.vm_size
  admin_username      = "azureuser"
  admin_password      = "P@ssw0rd1234!"
  nginx_port          = var.nginx_port
}

module "compute" {
  source              = "../../modules/compute"
  resource_group_name = "prod-rg"
  location            = "East US"
  vnet_name           = module.networking.vnet_name
  vnet_cidr           = module.networking.vnet_cidr
  subnet_name         = module.networking.subnet_name
  subnet_cidr         = module.networking.subnet_cidr
  nic_name            = "prod-nic"
  vm_name             = "prod-vm"
  vm_size             = var.vm_size
  admin_username      = "azureuser"
  admin_password      = "P@ssw0rd1234!"
}

module "loadbalancer" {
  source              = "../../modules/loadbalancer"
  resource_group_name = "prod-rg"
  location            = "East US"
  lb_name             = var.lb_name
  probe_port          = var.nginx_port
  frontend_port       = var.nginx_port
  backend_port        = var.nginx_port
  backend_nic_ids     = [module.nginx.nginx_nic_id]
}

module "keyvault" {
  source                  = "../../modules/keyvault"
  key_vault_name          = "prod-keyvault"
  location                = "East US"
  resource_group_name     = "prod-rg"
  tenant_id               = var.tenant_id
  terraform_user_object_id = var.terraform_user_object_id
  certificate_name        = "prod-ssl-cert"
  certificate_subject     = "CN=prod.example.com"
}
