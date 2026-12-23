# seafile

Docker Compose stack for the `seafile` LXC (VMID 102, `192.168.10.102`, pve01), deployed to `/opt/seafile`.

- **Seafile**: file sync and sharing
- **MariaDB** and **Redis**: database and cache

## Setup

1. Create an NFS share `tank/data/seafile`
2. Set up the LXC: `make apply-seafile`