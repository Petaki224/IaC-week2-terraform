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
  default = "iac-1b"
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
