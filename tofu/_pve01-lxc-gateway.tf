module "gateway" {
  source = "./modules/lxc"

  node_name   = "pve01"
  vm_id       = 100
  hostname    = "gateway"
  description = "gateway hosting caddy, pihole, & tailscale"

  cores     = 1
  memory    = 1024
  swap      = 512
  disk_size = 8
  tun       = true

  ip          = "192.168.10.6/24"

  ssh_public_keys = [var.ssh_public_key]
}
