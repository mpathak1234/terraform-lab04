locals {
  name         = "Terraform-Class"
  project      = "Learning"
  contactEmail = "yourHumberEmail"
  environment  = "Lab"
}

# Section 3 - Linux VM Variables

# Linux VM Name
variable "linux_name" {
  type        = string
  description = "Linux VM name"
  default     = "n01773535-u-vm1"
}

# VM Size
variable "vm_size" {
  description = "Size of the Linux VM"
  type        = string
  default     = "Standard_B2s_v2"
}


# Admin Username
variable "linux_admin_username" {
  type        = string
  description = "Admin username for the VM"
  default     = "n01773535"
}

# Public Key Path
variable "linux_public_key_path" {
  type        = string
  description = "Path to SSH public key"
  default     = "/home/n01773535/.ssh/id_rsa.pub"
}

# OS Disk Settings
variable "linux_os_disk_type" {
  type        = string
  description = "OS disk storage account type"
  default     = "Premium_LRS"
}

variable "linux_os_disk_size_gb" {
  type        = number
  description = "OS disk size in GB"
  default     = 32
}

variable "linux_os_disk_caching" {
  type        = string
  description = "OS disk caching mode"
  default     = "ReadWrite"
}

# Ubuntu Image Information (WORKS IN CANADA CENTRAL)
variable "linux_publisher" {
  type        = string
  description = "Image publisher"
  default     = "Canonical"
}

variable "linux_offer" {
  type        = string
  description = "Image offer"
  default     = "UbuntuServer"
}

variable "linux_sku" {
  type        = string
  description = "Image SKU"
  default     = "18.04-LTS"
}

variable "linux_version" {
  type        = string
  description = "Image version"
  default     = "latest"
}



variable "linux_avs" {
  description = "Linux availability set name"
  type        = string
  default     = "linux-avs-01"
}

variable "nb_count" {
  description = "Number of Linux VMs to create"
  type        = number
  default     = 2
}





# Admin username
variable "admin_username" {
  description = "Admin username for the Linux VM"
  type        = string
  default     = "azureuser"
}

# Admin password
variable "admin_password" {
  description = "Admin password for the Linux VM"
  type        = string
  default     = "Password123!"
  sensitive   = true
}
