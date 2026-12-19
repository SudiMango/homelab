output "vm_id" {
  value = proxmox_virtual_environment_container.this.vm_id
}

output "node_name" {
  value = proxmox_virtual_environment_container.this.node_name
}

output "ip" {
  description = "IPv4 address without the prefix length"
  value       = split("/", var.ip)[0]
}
