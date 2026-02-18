resource "azurerm_availability_set" "linux_avs" {
  name                = var.linux_avs
  location            = azurerm_resource_group.network_rg.location
  resource_group_name = azurerm_resource_group.network_rg.name

  platform_fault_domain_count  = 2
  platform_update_domain_count = 5
  managed                      = true
}

resource "azurerm_public_ip" "linux_pip" {
  count               = var.nb_count
  name                = "linux-pip-${count.index}"
  location            = azurerm_resource_group.network_rg.location
  resource_group_name = azurerm_resource_group.network_rg.name

  allocation_method = "Static"
  sku               = "Standard"
}

resource "azurerm_network_interface" "linux_nic" {
  count               = var.nb_count
  name                = "linux-nic-${count.index}"
  location            = azurerm_resource_group.network_rg.location
  resource_group_name = azurerm_resource_group.network_rg.name

  ip_configuration {
    name                          = "linux-ipcfg-${count.index}"
    subnet_id                     = azurerm_subnet.network_subnet1.id
    private_ip_address_allocation = "Dynamic"
    public_ip_address_id          = azurerm_public_ip.linux_pip[count.index].id
  }
}


resource "azurerm_linux_virtual_machine" "linux_vm" {
  count               = var.nb_count
  name                = "linux-vm-${count.index}"
  location            = azurerm_resource_group.network_rg.location
  resource_group_name = azurerm_resource_group.network_rg.name
  size                = var.vm_size

  network_interface_ids = [
    azurerm_network_interface.linux_nic[count.index].id
  ]

  availability_set_id = azurerm_availability_set.linux_avs.id

  computer_name  = "linuxvm${count.index}"
  admin_username = var.admin_username
  admin_password = var.admin_password

  disable_password_authentication = false

  os_disk {
    name                 = "linux-osdisk-${count.index}"
    caching              = "ReadWrite"
    storage_account_type = "Standard_LRS"
  }

  source_image_reference {
    publisher = "Canonical"
    offer     = "UbuntuServer"
    sku       = "18.04-LTS"
    version   = "latest"
  }
}



