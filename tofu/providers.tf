provider "proxmox" {
  endpoint  = var.proxmox_endpoint
  username = "root@pam"
  password = var.pve_root_password
  insecure  = true

  ssh {
    agent    = true
    username = "root"
  }
}