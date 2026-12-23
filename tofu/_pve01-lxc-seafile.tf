module "seafile" {
  source = "./modules/lxc"

  node_name   = "pve01"
  vm_id       = 102
  hostname    = "seafile"
  description = "cloud file storage for my homelab"

  cores     = 2
  memory    = 2048
  swap      = 1024
  disk_size = 8

  bind_mounts = [{
    host_path      = "/tank/data/seafile"
    container_path = "/opt/seafile/data"
  }]

  template_file_id = proxmox_download_file.debian_trixie_lxc_pve01.id

  ip          = "192.168.10.102/24"
  dns_servers = ["192.168.10.100"]

  ssh_public_keys = [var.ssh_public_key, var.ci_ssh_public_key]
}
