# immich

Docker Compose stack for the `immich` LXC (VMID 103, `192.168.10.103`, pve01), deployed to `/opt/immich`.

- **Immich**: photo and video library
- **Machine learning**: runs in the same LXC on the Intel iGPU (OpenVINO) and RAM

## Setup

1. Create an NFS share `tank/data/immich` on pve01 (bind-mounted into the LXC at `/opt/immich/data`) and share it with `192.168.10.103`
2. Ensure the `gid` in `tofu/_pve01-lxc-immich.tf` matches the host's `render` group
3. Set up the LXC: `make apply-immich`
4. Open `https://immich.home.sudicodes.xyz` and create the admin account

A separate GPU machine learning LXC was tried and dropped (my GPU doesn't have enough VRAM 😭). See [deprecated/immich-ml](../../deprecated/immich-ml/).
