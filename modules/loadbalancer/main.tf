resource "azurerm_resource_group" "this" {
	name     = var.resource_group_name
	location = var.location
}

resource "azurerm_public_ip" "this" {
	name                = "${var.lb_name}-public-ip"
	location            = azurerm_resource_group.this.location
	resource_group_name = azurerm_resource_group.this.name
	allocation_method   = "Static"
	sku                 = "Standard"
}

resource "azurerm_lb" "this" {
	name                = var.lb_name
	location            = azurerm_resource_group.this.location
	resource_group_name = azurerm_resource_group.this.name
	sku                 = "Standard"

	frontend_ip_configuration {
		name                 = "PublicIPAddress"
		public_ip_address_id = azurerm_public_ip.this.id
	}
}

resource "azurerm_lb_backend_address_pool" "this" {
	name            = "${var.lb_name}-bepool"
	loadbalancer_id = azurerm_lb.this.id
}

resource "azurerm_network_interface_backend_address_pool_association" "backend_assoc" {
  count                   = length(var.backend_nic_ids)
  network_interface_id    = var.backend_nic_ids[count.index]
  ip_configuration_name   = "internal"
  backend_address_pool_id = azurerm_lb_backend_address_pool.this.id
}

resource "azurerm_lb_probe" "this" {
	name                = "${var.lb_name}-probe"
	resource_group_name = azurerm_resource_group.this.name
	loadbalancer_id     = azurerm_lb.this.id
	protocol            = "Tcp"
	port                = var.probe_port
}

resource "azurerm_lb_rule" "this" {
	name                           = "${var.lb_name}-rule"
	resource_group_name            = azurerm_resource_group.this.name
	loadbalancer_id                = azurerm_lb.this.id
	protocol                      = "Tcp"
	frontend_port                  = var.frontend_port
	backend_port                   = var.backend_port
	frontend_ip_configuration_name = "PublicIPAddress"
	backend_address_pool_id        = azurerm_lb_backend_address_pool.this.id
	probe_id                      = azurerm_lb_probe.this.id
}