terraform {
  required_version = ">= 1.6"

  required_providers {
    proxmox = {
      source  = "bpg/proxmox"
      version = "~> 0.124"
    }
  }
}

provider "proxmox" {
  endpoint  = var.pm_endpoint
  api_token = var.pm_api_token
  insecure  = true # proxmox heeft een eigen certificaat

  # disk maken van het cloud image gaat via ssh
  ssh {
    username    = "root"
    private_key = file(pathexpand(var.pm_ssh_private_key_file))
  }
}
