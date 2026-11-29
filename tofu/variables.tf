# Proxmox / shared

variable "proxmox_endpoint" {
  type = string
}

variable "pve_root_password" {
  type      = string
  sensitive = true
}

variable "node_name" {
  type = string
}

variable "lan_gateway" {
  type = string
}

variable "ssh_public_key" {
  type = string
}

# Other

variable "gateway_ip" {
  type    = string
  default = "192.168.10.6/24"
}

variable "datastore_id" {
  type    = string
  default = "local-lvm"
}
variable "bridge" {
  type    = string
  default = "vmbr0"
}
