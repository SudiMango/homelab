module "k3s-worker-01" {
  source = "./modules/vm"

  node_name   = "pve01"
  vm_id       = 111
  name        = "k3s-worker-01"
  username    = "sudi"
  description = "k3s worker node for testing k3s and hosting apps"

  cores     = 1
  memory    = 1024
  disk_size = 10

  image_file_id       = proxmox_download_file.ubuntu_noble_pve02.id
  vendor_data_file_id = proxmox_virtual_environment_file.vendor_data_pve02.id
  agent               = true

  ip          = "192.168.10.111/24"
  dns_servers = ["192.168.10.100"]

  ssh_public_keys = [var.ssh_public_key, var.ci_ssh_public_key]
}
