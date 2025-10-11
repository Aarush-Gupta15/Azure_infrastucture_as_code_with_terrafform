resource "azurerm_resource_group" "this" {
	name     = var.resource_group_name
	location = var.location
}

resource "azurerm_public_ip" "this" {
	name                = "nginx-public-ip"
	location            = azurerm_resource_group.this.location
	resource_group_name = azurerm_resource_group.this.name
	allocation_method   = "Static"
	sku                 = "Standard"
}

resource "azurerm_network_interface" "this" {
	name                = "nginx-nic"
	location            = azurerm_resource_group.this.location
	resource_group_name = azurerm_resource_group.this.name

	ip_configuration {
		name                          = "internal"
		subnet_id                     = var.subnet_id
		private_ip_address_allocation = "Dynamic"
		public_ip_address_id          = azurerm_public_ip.this.id
	}
}

resource "azurerm_linux_virtual_machine" "this" {
	name                = "nginx-vm"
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
		offer     = "0001-com-ubuntu-server-focal"
		sku       = "20_04-lts"
		version   = "latest"
	}

	custom_data = base64encode(<<EOF
#!/bin/bash
apt-get update
apt-get install -y docker.io
systemctl enable docker
systemctl start docker
# Pull and run NGINX container
DOCKER_IMAGE="nginx:latest"
docker pull $DOCKER_IMAGE
docker run -d --name nginx -p ${var.nginx_port}:80 $DOCKER_IMAGE
EOF
	)
}