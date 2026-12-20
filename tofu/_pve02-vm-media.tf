module "media" {
  source = "./modules/vm"

  node_name   = "pve02"
  vm_id       = 101
  name        = "media"
  username    = "sudi"
  description = "media stack: jellyfin, aurral, *arr, downloads behind gluetun"

  cores     = 4
  memory    = 6144
  disk_size = 32

  image_file_id       = proxmox_download_file.ubuntu_noble_pve02.id
  vendor_data_file_id = proxmox_virtual_environment_file.vendor_data_pve02.id
  agent               = true

  # Intel iGPU for Jellyfin hardware transcoding (bound to vfio-pci on pve02)
  pci_devices = [{ id = "0000:00:02.0" }]

  ip = "192.168.10.120/24"

  ssh_public_keys = [var.ssh_public_key]
}
