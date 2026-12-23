# gateway

Docker Compose stack for the `gateway` LXC (VMID 100, `192.168.10.100`), deployed to `/opt/gateway`.

- **Pi-hole**: LAN DNS and ad blocking, answers `*.home.sudicodes.xyz` with the gateway IP
- **Caddy**: reverse proxy with a wildcard Let's Encrypt cert (DNS-01 via Cloudflare)
- **Tailscale**: subnet router for `192.168.10.0/24` and exit node

## Setup

1. Create a new one-time use Tailscale auth key.
2. Set up LXC: `make apply-gateway`
4. Approve the subnet route and exit node in the Tailscale admin console, and disable key expiry.
5. Point the Cloudflare `*.home.sudicodes.xyz` record at `192.168.10.100`
6. Set the router's DHCP DNS server to `192.168.10.100`