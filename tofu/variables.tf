variable "proxmox_endpoint" {
  description = "Any node's API URL; the cluster API can manage guests on every node"
  type        = string
}

variable "pve_root_password" {
  type      = string
  sensitive = true
}

variable "ssh_public_key" {
  type = string
}

variable "ci_ssh_public_key" {
  type = string
}
