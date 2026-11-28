variable "subscription_id" {
  type = string
}

variable "resource_group_name" {
  description = "bestaande resource group"
  type        = string
}

variable "ssh_key_name" {
  description = "ssh key in azure"
  type        = string
}

variable "ssh_key_resource_group" {
  type    = string
  default = null
}

variable "prefix" {
  type    = string
  default = "iac-2b"
}

variable "vm_count" {
  type    = number
  default = 2
}

variable "vm_size" {
  description = "B2ats_v2 of DS1_v2 volgens de opdracht"
  type        = string
  default     = "Standard_DS1_v2"
}

variable "admin_username" {
  type    = string
  default = "iac"
}

variable "allowed_ssh_cidr" {
  description = "wie mag ssh'en"
  type        = string
  default     = "*"
}

variable "vnet_cidr" {
  type    = string
  default = "10.20.0.0/16"
}

variable "subnet_cidr" {
  type    = string
  default = "10.20.1.0/24"
}
