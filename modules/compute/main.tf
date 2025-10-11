resource "azurerm_resource_group" "this" {
	name     = var.resource_group_name
	location = var.location
}

resource "azurerm_virtual_network" "this" {
	name                = var.vnet_name
	address_space       = [var.vnet_cidr]
	location            = azurerm_resource_group.this.location
	resource_group_name = azurerm_resource_group.this.name
}

resource "azurerm_subnet" "this" {
	name                 = var.subnet_name
	resource_group_name  = azurerm_resource_group.this.name
	virtual_network_name = azurerm_virtual_network.this.name
	address_prefixes     = [var.subnet_cidr]
}

resource "azurerm_network_interface" "this" {
	name                = var.nic_name
	location            = azurerm_resource_group.this.location
	resource_group_name = azurerm_resource_group.this.name

	ip_configuration {
		name                          = "internal"
		subnet_id                     = azurerm_subnet.this.id
		private_ip_address_allocation = "Dynamic"
	}
}

resource "azurerm_linux_virtual_machine" "this" {
	name                = var.vm_name
	resource_group_name = azurerm_resource_group.this.name
	location            = azurerm_resource_group.this.location
	size                = var.vm_size
	admin_username      = var.admin_username
	admin_password      = var.admin_password
	network_interface_ids = [azurerm_network_interface.this.id]
	disable_password_authentication = false

	os_disk {
		caching              = "ReadWrite"
		storage_account_type = "Standard_LRS"
		name                 = "osdisk"
	}

	source_image_reference {
		publisher = "Canonical"
		offer     = "UbuntuServer"
		sku       = "18.04-LTS"
		version   = "latest"
	}
}