resource "proxmox_virtual_environment_file" "vendor_data_pve01" {
  node_name    = "pve01"
  datastore_id = "local"
  content_type = "snippets"

  source_raw {
    data      = file("${path.module}/cloud-init/vendor-data.yaml")
    file_name = "vendor-data.yaml"
  }
}

resource "proxmox_virtual_environment_file" "vendor_data_pve02" {
  node_name    = "pve02"
  datastore_id = "local"
  content_type = "snippets"

  source_raw {
    data      = file("${path.module}/cloud-init/vendor-data.yaml")
    file_name = "vendor-data.yaml"
  }
}
