variable "location" {
  description = "Azure region"
  type        = string
}

variable "resource_group_name" {
  description = "Azure resource group name"
  type        = string
}

variable "vm_name" {
  description = "Virtual machine name"
  type        = string
}

variable "vm_size" {
  description = "Azure virtual machine size"
  type        = string
  default     = "Standard_B2s"
}

variable "admin_username" {
  description = "Linux administrator username"
  type        = string
  default     = "azureuser"
}

variable "ssh_public_key_path" {
  description = "Path to the SSH public key"
  type        = string
}

variable "admin_ssh_allowed_cidr" {
  description = "CIDR allowed to access SSH"
  type        = string
  default     = "*"
}

variable "vnet_name" {
  type        = string
  description = "The name of Vnet"
}

variable "subnet_name" {
  type        = string
  description = "The name of Vnet"
}

variable "nsg_name" {
  type        = string
  description = "The name of Vnet"
}

variable "vm_disk_size" {
  type        = number
  description = "Size of vm disk"
}

variable "vnet_address_space" {
  type        = tuple([string, string, number])
  description = "values for vnet ranges and CIDR blocks"
  default     = ["10.0.0.0/16", "10.0.1.0", 24]
}
