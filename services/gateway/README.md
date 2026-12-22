# gateway

Docker Compose stack for the `gateway` LXC on Proxmox (`192.168.10.6`, VMID 100):

- **Pi-hole**: LAN DNS, ad blocking, answers `*.home.sudicodes.xyz` locally with the gateway IP
- **Caddy**: reverse proxy with a wildcard Let's Encrypt cert (DNS-01 via Cloudflare), built with the Cloudflare plugin
- **Tailscale**: remote access, subnet router for `192.168.10.0/24`, exit node

## Layout (on the LXC: `/gateway`)

```
compose.yml
.env              # secrets (gitignored)
caddy/            # Dockerfile, Caddyfile; data/ and config/ are runtime (gitignored, back up data/)
pihole/etc-pihole # runtime (gitignored, back up)
tailscale/        # node identity (gitignored, secret)
```

## Set up from scratch

Needs the PVE root password and SSH key on the PVE host, a filled-in `.env`, and the Proxmox template `debian-13-standard_13.6-1_amd64.tar.zst` on `local`.

1. **Create the LXC** (`tofu/`): copy `terraform.tfvars.example` to `terraform.tfvars`, fill it in, then
   ```bash
   cd tofu && tofu init && tofu apply
   ```
   Unprivileged, nesting on, and `/dev/net/tun` passed through. Passthrough only works when the provider logs in as `root@pam` with a password, not an API token.
2. **Create `services/gateway/.env`**:
   ```
   GATEWAY_IP=...             # overwritten by Ansible with the LXC IP
   PIHOLE_PASSWORD=...
   CF_API_TOKEN=...           # Cloudflare token: Zone:DNS:Edit + Zone:Zone:Read on sudicodes.xyz
   TS_AUTHKEY=tskey-...       # Tailscale admin console > Keys; only used on first login
   ```
3. **Configure it** (`ansible/`): load your SSH key into the agent (`ssh-add`), then
   ```bash
   cd ansible && ansible-playbook playbooks/gateway.yml
   ```
   Updates apt, installs Docker, enables IP forwarding, copies this folder to `/gateway`, sets `GATEWAY_IP`, and runs `docker compose up -d --build`. The first Caddy build takes several minutes. Re-running is safe.
4. **Tailscale admin console**: approve the `192.168.10.0/24` route and exit node, and disable key expiry for the machine.
5. **Cloudflare**: the `*.home` record must point at `192.168.10.6`.
6. **Router**: set the DHCP DNS server to `192.168.10.6`.

Verify:

```bash
docker compose ps
dig pihole.home.sudicodes.xyz @192.168.10.6        # returns 192.168.10.6
dig doubleclick.net @192.168.10.6                  # returns 0.0.0.0 (blocked)
docker compose exec tailscale tailscale status
```

The Pi-hole UI is only reachable through Caddy: `https://pihole.home.sudicodes.xyz/admin/`.

## How it works

- Pi-hole binds port 53 to `GATEWAY_IP` only, which avoids clashing with `systemd-resolved`. Caddy and Pi-hole share the `gateway-net` bridge. Tailscale uses host networking.
- `_acme-challenge.home.sudicodes.xyz` is forwarded upstream so the local override does not hide Caddy's TXT record.
- The LXC's own resolver is `1.1.1.1`, not its own Pi-hole, so it can pull images after a reboot.
- Certs live in `caddy/data` and renew about 30 days before expiry. Serving them needs no internet. Renewal does.

## Operations

```bash
docker compose ps
docker compose logs -f <service>
docker compose up -d --build                       # apply changes
docker compose exec caddy caddy reload --config /etc/caddy/Caddyfile   # after Caddyfile edits (or: make reload)
docker compose pull && docker compose up -d        # update Pi-hole and Tailscale
```

Add a service: add a `@name host name.home.sudicodes.xyz` matcher and `handle { reverse_proxy ip:port }` block in `caddy/Caddyfile`, then reload.

Back up: `.env`, `caddy/data`, `pihole/etc-pihole` (or a Pi-hole Teleporter export). The rest comes from git. Re-running Ansible does not overwrite runtime folders.

## Troubleshooting

- **Port 53 in use**: `ss -lntup | grep ':53 '`. Usually `systemd-resolved`.
- **No cert**: `docker compose logs caddy`. Check the Cloudflare token permissions and the `_acme-challenge` forward.
- **`unrecognized module: dns.providers.cloudflare`**: `docker compose build --no-cache caddy`.
- **502 from Caddy**: the upstream IP or port in the Caddyfile is wrong, or that service is down.
- **Tailscale won't start**: check `/dev/net/tun` exists in the LXC (`ls -l /dev/net/tun`).
- **Docker fails with a keyring error**: add `keyctl = true` to `features` in `tofu/gateway.tf`.
- **Re-created LXC shows as a new Tailscale node**: delete the old machine in the admin console first.
- **Gateway down means no DNS**: the router hands out only Pi-hole.
