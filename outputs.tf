# Availability Set Name
output "linux_availability_set_name" {
  description = "Linux availability set name"
  value       = azurerm_availability_set.linux_avs.name
}

# VM hostnames (multiple)
output "vm_hostnames" {
  description = "Hostnames of the Linux VMs"
  value       = azurerm_linux_virtual_machine.linux_vm[*].computer_name
}

# VM FQDNs (multiple)
output "vm_fqdns" {
  description = "FQDNs of the Linux VMs"
  value       = azurerm_public_ip.linux_pip[*].fqdn
}

# Private IP addresses (multiple)
output "vm_private_ips" {
  description = "Private IP addresses of the VMs"
  value = [
    for nic in azurerm_network_interface.linux_nic :
    nic.ip_configuration[0].private_ip_address
  ]
}

# Public IP addresses (multiple)
output "vm_public_ips" {
  description = "Public IP addresses of the VMs"
  value       = azurerm_public_ip.linux_pip[*].ip_address
}

# Virtual network name (single)
output "vnet_name" {
  description = "Virtual network name"
  value       = azurerm_virtual_network.network_vnet.name
}

# Virtual network address space (single)
output "vnet_address_space" {
  description = "Virtual network address space"
  value       = azurerm_virtual_network.network_vnet.address_space
}

# Subnet 1 name (single)
output "subnet1_name" {
  description = "Subnet 1 name"
  value       = azurerm_subnet.network_subnet1.name
}

# Subnet 1 address prefix (single)
output "subnet1_address_prefix" {
  description = "Subnet 1 address prefix"
  value       = azurerm_subnet.network_subnet1.address_prefixes
}
