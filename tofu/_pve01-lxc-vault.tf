module "vault" {
  source = "./modules/lxc"

  node_name   = "pve01"
  vm_id       = 104
  hostname    = "vault"
  description = "passwords and secrets vault hosting vaultwarden and infisical"

  cores     = 2
  memory    = 2048
  swap      = 512
  disk_size = 8

  bind_mounts = [
    {
      host_path      = "/tank/data/vault/vaultwarden"
      container_path = "/opt/vaultwarden/data"
    },
    {
      host_path      = "/tank/data/vault/infisical"
      container_path = "/opt/infisical/data"
    }
  ]

  template_file_id = proxmox_download_file.debian_trixie_lxc_pve01.id

  ip          = "192.168.10.104/24"
  dns_servers = ["192.168.10.100"]

  ssh_public_keys = [var.ssh_public_key, var.ci_ssh_public_key]
}
