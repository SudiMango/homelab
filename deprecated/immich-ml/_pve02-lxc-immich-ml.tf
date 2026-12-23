module "immich-ml" {
  source = "./modules/lxc"

  node_name   = "pve02"
  vm_id       = 121
  hostname    = "immich-ml"
  description = "immich machine learning stuff running on the GTX 1050-ti"

  cores     = 2
  memory    = 4096
  swap      = 1024
  disk_size = 16

  devices = [
    "/dev/nvidia0",
    "/dev/nvidiactl",
    "/dev/nvidia-uvm",
    "/dev/nvidia-uvm-tools",
  ]

  template_file_id = proxmox_download_file.debian_trixie_lxc_pve01.id

  ip = "192.168.10.122/24"

  # commented because of error. uncomment when actually using
  # ssh_public_keys = [var.ssh_public_key, var.ci_ssh_public_key]
}
