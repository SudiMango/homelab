module "llm" {
  source = "./modules/lxc"

  node_name   = "pve02"
  vm_id       = 121
  hostname    = "llm"
  description = "llm stack"

  cores     = 2
  memory    = 4096
  swap      = 1024
  disk_size = 24

  devices = [
    { path = "/dev/nvidia0" },
    { path = "/dev/nvidiactl" },
    { path = "/dev/nvidia-uvm" },
    { path = "/dev/nvidia-uvm-tools" },
  ]

  bind_mounts = [{
    host_path      = "/mnt/llm"
    container_path = "/opt/llm/data"
  }]

  template_file_id = proxmox_download_file.debian_trixie_lxc_pve01.id

  ip          = "192.168.10.121/24"
  dns_servers = ["192.168.10.100"]

  ssh_public_keys = [var.ssh_public_key, var.ci_ssh_public_key]
}
