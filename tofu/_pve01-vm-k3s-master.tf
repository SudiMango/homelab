module "k3s-master" {
  source = "./modules/vm"

  node_name   = "pve01"
  vm_id       = 110
  name        = "k3s-master"
  username    = "sudi"
  description = "k3s control pane node for testing k3s and hosting apps"

  cores     = 2
  memory    = 2048
  disk_size = 10

  image_file_id       = proxmox_download_file.ubuntu_noble_pve01.id
  vendor_data_file_id = proxmox_virtual_environment_file.vendor_data_pve01.id
  agent               = true

  ip          = "192.168.10.110/24"
  dns_servers = ["192.168.10.100"]

  ssh_public_keys = [var.ssh_public_key, var.ci_ssh_public_key]
}
