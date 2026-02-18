# -------------------------
# Section 2 - Variables File
# -------------------------

# Resource Group
variable "rg_name" {
  type        = string
  description = "Resource group name"
  default     = "network-rg"
}

# Location (UPDATED)
variable "location" {
  type        = string
  description = "Azure region"
  default     = "canadacentral"
}

# Virtual Network
variable "vnet_name" {
  type        = string
  description = "Virtual network name"
  default     = "network-vnet"
}

variable "vnet_address_space" {
  type        = list(string)
  description = "Address space for the virtual network"
  default     = ["10.0.0.0/16"]
}

# Subnets
variable "subnet1_name" {
  type        = string
  description = "Subnet 1 name"
  default     = "network-subnet1"
}

variable "subnet1_prefix" {
  type        = list(string)
  description = "Subnet 1 address prefix"
  default     = ["10.0.0.0/24"]
}

variable "subnet2_name" {
  type        = string
  description = "Subnet 2 name"
  default     = "network-subnet2"
}

variable "subnet2_prefix" {
  type        = list(string)
  description = "Subnet 2 address prefix"
  default     = ["10.0.1.0/24"]
}

# Network Security Groups
variable "nsg1_name" {
  type        = string
  description = "Network Security Group 1 name"
  default     = "network-nsg1"
}

variable "nsg2_name" {
  type        = string
  description = "Network Security Group 2 name"
  default     = "network-nsg2"
}
