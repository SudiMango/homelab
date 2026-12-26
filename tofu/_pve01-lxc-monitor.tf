module "monitor" {
  source = "./modules/lxc"

  node_name   = "pve01"
  vm_id       = 101
  hostname    = "monitor"
  description = "monitoring stack running grafana, prometheus, alertmanager, uptime kuma, and homarr"

  cores     = 2
  memory    = 2048
  swap      = 512
  disk_size = 16

  template_file_id = proxmox_download_file.debian_trixie_lxc_pve01.id

  ip          = "192.168.10.101/24"
  dns_servers = ["192.168.10.100"]

  ssh_public_keys = [var.ssh_public_key, var.ci_ssh_public_key]
}
