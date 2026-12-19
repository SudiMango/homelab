// LXC Images

resource "proxmox_download_file" "debian_trixie_lxc_pve01" {
  node_name           = "pve01"
  datastore_id        = "local"
  content_type        = "vztmpl"
  url                 = "http://download.proxmox.com/images/system/debian-13-standard_13.6-1_amd64.tar.zst"
  file_name           = "debian-13-standard_13.6-1_amd64.tar.zst"
  overwrite_unmanaged = true
}

resource "proxmox_download_file" "debian_trixie_lxc_pve02" {
  node_name           = "pve02"
  datastore_id        = "local"
  content_type        = "vztmpl"
  url                 = "http://download.proxmox.com/images/system/debian-13-standard_13.6-1_amd64.tar.zst"
  file_name           = "debian-13-standard_13.6-1_amd64.tar.zst"
  overwrite_unmanaged = true
}

// VM Images

resource "proxmox_download_file" "ubuntu_noble_pve01" {
  node_name    = "pve01"
  datastore_id = "local"
  content_type = "iso"
  url          = "https://cloud-images.ubuntu.com/noble/current/noble-server-cloudimg-amd64.img"
  file_name    = "noble-server-cloudimg-amd64.img"
  overwrite    = false
}

resource "proxmox_download_file" "ubuntu_noble_pve02" {
  node_name    = "pve02"
  datastore_id = "local"
  content_type = "iso"
  url          = "https://cloud-images.ubuntu.com/noble/current/noble-server-cloudimg-amd64.img"
  file_name    = "noble-server-cloudimg-amd64.img"
  overwrite    = false
}