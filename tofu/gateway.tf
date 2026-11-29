resource "proxmox_virtual_environment_container" "gateway" {
  node_name     = var.node_name
  vm_id         = 100
  description   = "gateway hosting caddy, pihole, & tailscale"
  unprivileged  = true
  start_on_boot = true

  features {
    nesting = true
  }

  cpu { cores = 1 }
  memory {
    dedicated = 1024
    swap      = 512
  }
  device_passthrough {
    path = "/dev/net/tun"
  }

  disk {
    datastore_id = var.datastore_id
    size         = 8
  }

  network_interface {
    name   = "eth0"
    bridge = var.bridge
  }

  initialization {
    hostname = "gateway"

    ip_config {
      ipv4 {
        address = var.gateway_ip
        gateway = var.lan_gateway
      }
    }

    dns {
      servers = ["1.1.1.1"]
    }

    user_account {
      keys = [var.ssh_public_key]
    }
  }

  operating_system {
    template_file_id = "local:vztmpl/debian-13-standard_13.6-1_amd64.tar.zst"
    type             = "debian"
  }
}