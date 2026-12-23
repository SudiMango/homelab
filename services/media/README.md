# media

Docker Compose stack for the `media` VM (VMID 120, `192.168.10.120`, pve02), deployed to `/opt/media`.

- **Jellyfin**: media server with Intel iGPU transcoding, plus Seerr (requests) and Jellystat (stats)
- **Arr stack**: Sonarr, Radarr, Bazarr, and Aurral
- **Downloads**: qBittorrent, slskd, Prowlarr and FlareSolverr, all routed through Gluetun (ProtonVPN WireGuard)

## Setup

1. Ensure that `intel_iommu=on` is there for the `GRUB_CMDLINE_LINUX_DEFAULT` variable in the hosts's `/etc/default/grub`
2. Create a WireGuard configuration in [ProtonVpn](https://account.protonvpn.com/downloads) and use that for the .env file with the following settings:
    - Platform = GNU/Linux
    - Level for NetShield blocker filtering = No filter
    - Moderate NAT = off
    - NAT-PMP (Port Forwarding) = on
    - VPN Accelerator = on
3. Create an NFS share `tank/data/media` on pve01 and share it with `192.168.10.120`
4. Set up the VM: `make apply-media`
5. Configure each app in its web UI on first run