locals {
  all_vms = concat(
    proxmox_virtual_environment_vm.webserver,
    [proxmox_virtual_environment_vm.databaseserver],
  )

  vm_ips = {
    for vm in local.all_vms :
    vm.name => try([for ip in flatten(vm.ipv4_addresses) : ip if ip != "127.0.0.1"][0], "unknown")
  }
}

output "vm_ips" {
  value = local.vm_ips
}

# ip adressen naar een bestand (opdracht)
resource "local_file" "ip_addresses" {
  filename        = "${path.module}/ip_addresses.txt"
  file_permission = "0644"
  content         = join("\n", [for name, ip in local.vm_ips : "${name} ${ip}"])
}
