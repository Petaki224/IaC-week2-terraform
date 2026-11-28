variable "pm_endpoint" {
  type    = string
  default = "https://192.168.1.32:8006/"
}

variable "pm_api_token" {
  description = "proxmox api token"
  type        = string
  sensitive   = true
}

variable "pm_ssh_private_key_file" {
  description = "ssh key voor root op pve1"
  type        = string
  default     = "~/.ssh/homelab"
}

variable "node_name" {
  type    = string
  default = "pve1"
}

variable "image_datastore" {
  type    = string
  default = "local"
}

variable "vm_datastore" {
  type    = string
  default = "local-lvm"
}

variable "bridge" {
  type    = string
  default = "vmbr0"
}

variable "ubuntu_image_url" {
  type    = string
  default = "https://cloud-images.ubuntu.com/noble/current/noble-server-cloudimg-amd64.img"
}

variable "vm_name" {
  type    = string
  default = "ubuntu-1a"
}

variable "vm_cores" {
  type    = number
  default = 1
}

variable "vm_memory" {
  description = "in MB"
  type        = number
  default     = 1024
}
