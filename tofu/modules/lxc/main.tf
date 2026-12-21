resource "proxmox_virtual_environment_container" "this" {
  node_name     = var.node_name
  vm_id         = var.vm_id
  description   = var.description
  unprivileged  = var.unprivileged
  start_on_boot = var.start_on_boot

  features {
    nesting = var.nesting
  }

  cpu {
    cores = var.cores
  }

  memory {
    dedicated = var.memory
    swap      = var.swap
  }

  dynamic "device_passthrough" {
    for_each = var.devices
    content {
      path = device_passthrough.value.path
      gid  = device_passthrough.value.gid
    }
  }

  disk {
    datastore_id = "local-lvm"
    size         = var.disk_size
  }

  dynamic "mount_point" {
    for_each = var.bind_mounts
    content {
      volume = mount_point.value.host_path
      path   = mount_point.value.container_path
    }
  }

  network_interface {
    name   = "eth0"
    bridge = "vmbr0"
  }

  initialization {
    hostname = var.hostname

    ip_config {
      ipv4 {
        address = var.ip
        gateway = "192.168.10.1"
      }
    }

    dns {
      servers = var.dns_servers
    }

    user_account {
      keys = var.ssh_public_keys
    }
  }

  operating_system {
    template_file_id = var.template_file_id
    type             = var.os_type
  }

  lifecycle {
    ignore_changes = [
      operating_system[0].template_file_id,
      initialization[0].user_account,
    ]
  }
}
