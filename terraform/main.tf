# RESOURCE GROUP

resource "azurerm_resource_group" "userhub" {
  name     = var.resource_group_name
  location = var.location
  tags = {
    project = local.common_tags.project
  }
}


# VIRTUAL NETWORK

resource "azurerm_virtual_network" "userhub" {
  name                = var.vnet_name
  address_space       = [element(var.vnet_address_space, 0)]
  location            = azurerm_resource_group.userhub.location
  resource_group_name = azurerm_resource_group.userhub.name

  tags = local.common_tags
}


# SUBNET

resource "azurerm_subnet" "userhub" {
  name                 = var.subnet_name
  resource_group_name  = azurerm_resource_group.userhub.name
  virtual_network_name = azurerm_virtual_network.userhub.name
  address_prefixes     = ["${element(var.vnet_address_space, 1)}/${element(var.vnet_address_space, 2)}"]
}


# NETWORK SECURITY GROUP

resource "azurerm_network_security_group" "userhub" {
  name                = var.nsg_name
  location            = azurerm_resource_group.userhub.location
  resource_group_name = azurerm_resource_group.userhub.name

  # SSH access
  security_rule {
    name                       = "Allow-SSH"
    priority                   = 1001
    direction                  = "Inbound"
    access                     = "Allow"
    protocol                   = "Tcp"
    source_port_range          = "*"
    destination_port_range     = "22"
    source_address_prefix      = var.admin_ssh_allowed_cidr
    destination_address_prefix = "*"
  }

  # HTTP access
  security_rule {
    name                       = "Allow-HTTP"
    priority                   = 1002
    direction                  = "Inbound"
    access                     = "Allow"
    protocol                   = "Tcp"
    source_port_range          = "*"
    destination_port_range     = "80"
    source_address_prefix      = "*"
    destination_address_prefix = "*"
  }

  # HTTPS access
  security_rule {
    name                       = "Allow-HTTPS"
    priority                   = 1003
    direction                  = "Inbound"
    access                     = "Allow"
    protocol                   = "Tcp"
    source_port_range          = "*"
    destination_port_range     = "443"
    source_address_prefix      = "*"
    destination_address_prefix = "*"
  }

  tags = local.common_tags
}


# PUBLIC IP

resource "azurerm_public_ip" "userhub" {
  name                = "userhub-public-ip"
  location            = azurerm_resource_group.userhub.location
  resource_group_name = azurerm_resource_group.userhub.name

  allocation_method = "Static"
  sku               = "Standard"

  tags = local.common_tags
}


# NETWORK INTERFACE

resource "azurerm_network_interface" "userhub" {
  name                = "userhub-nic"
  location            = azurerm_resource_group.userhub.location
  resource_group_name = azurerm_resource_group.userhub.name

  ip_configuration {
    name                          = "internal"
    subnet_id                     = azurerm_subnet.userhub.id
    private_ip_address_allocation = "Dynamic"
    public_ip_address_id          = azurerm_public_ip.userhub.id
  }

  tags = local.common_tags
}


# ASSOCIATE NSG WITH NETWORK INTERFACE

resource "azurerm_network_interface_security_group_association" "userhub" {
  network_interface_id      = azurerm_network_interface.userhub.id
  network_security_group_id = azurerm_network_security_group.userhub.id
}


# LINUX VIRTUAL MACHINE

resource "azurerm_linux_virtual_machine" "userhub" {
  identity {
    type = "SystemAssigned"
  }
  name                = var.vm_name
  computer_name       = var.vm_name
  resource_group_name = azurerm_resource_group.userhub.name
  location            = azurerm_resource_group.userhub.location
  size                = var.vm_size

  custom_data = base64encode(file("${path.module}/cloud-init.yaml"))

  admin_username                  = var.admin_username
  disable_password_authentication = true

  network_interface_ids = [
    azurerm_network_interface.userhub.id
  ]

  # SSH authentication
  admin_ssh_key {
    username   = var.admin_username
    public_key = file(var.ssh_public_key_path)
  }

  # OS disk
  os_disk {
    name                 = "${var.vm_name}-os-disk"
    caching              = "ReadWrite"
    storage_account_type = "StandardSSD_LRS"
    disk_size_gb         = var.vm_disk_size
  }

  # Ubuntu Server 24.04 LTS Gen2
  source_image_reference {
    publisher = "Canonical"
    offer     = "ubuntu-24_04-lts"
    sku       = "server"
    version   = "latest"
  }

  tags = local.common_tags
}
