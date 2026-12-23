module "immich" {
  source = "./modules/lxc"

  node_name   = "pve01"
  vm_id       = 103
  hostname    = "immich"
  description = "cloud photo and video storage for my homelab"

  cores     = 4
  memory    = 8192
  swap      = 2048
  disk_size = 20

  devices = [
    { path = "/dev/dri/renderD128", gid = 992 },
  ]

  bind_mounts = [{
    host_path      = "/tank/data/immich"
    container_path = "/opt/immich/data"
  }]

  template_file_id = proxmox_download_file.debian_trixie_lxc_pve01.id

  ip          = "192.168.10.103/24"
  dns_servers = ["192.168.10.100"]

  ssh_public_keys = [var.ssh_public_key, var.ci_ssh_public_key]
}
