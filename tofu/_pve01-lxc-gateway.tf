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

  devices = [{ path = "/dev/net/tun" }]

  template_file_id = proxmox_download_file.debian_trixie_lxc_pve01.id

  ip          = "192.168.10.100/24"
  dns_servers = ["1.1.1.1"]

  ssh_public_keys = [var.ssh_public_key, var.ci_ssh_public_key]
}
