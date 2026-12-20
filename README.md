# Homelab

Proxmox homelab, provisioned with OpenTofu and configured with Ansible.

| Folder | What |
|---|---|
| [tofu/](tofu/) | OpenTofu: creates the LXCs and VMs on Proxmox |
| [ansible/](ansible/) | Ansible: configures them (packages, Docker, deploys the stacks) |
| [gateway/](gateway/) | Docker Compose stack for the gateway LXC: Pi-hole, Caddy, Tailscale (see its [README](gateway/README.md)) |

## Guests

| Name | VMID | IP | Role |
|---|---|---|---|
| gateway | 100 | 192.168.10.6 | DNS, reverse proxy, Tailscale (LXC, managed here) |
| monitor | 101 | 192.168.10.7 | Monitoring stack (not managed here yet) |
| media | 102 | 192.168.10.10 | Media stack (not managed here yet) |

## Usage

Prerequisites: OpenTofu, Ansible (`ansible-core` plus `ansible.posix` and `community.docker`), `rsync`, and an SSH key loaded in `ssh-agent`.

```bash
make gateway      # tofu apply, then run the gateway playbook
```

Or run the tools separately:

```bash
cd tofu && tofu init && tofu plan && tofu apply
cd ansible && ansible-playbook playbooks/gateway.yml            # add --check --diff for a dry run
```

## Secrets (all gitignored)

- `tofu/terraform.tfvars`: Proxmox endpoint, root password, IPs, SSH public key (see `terraform.tfvars.example`)
- `gateway/.env`: Pi-hole password, Cloudflare and Tailscale tokens
- `tofu/.env.r2`: R2 keys and endpoint for the tofu state backend, loaded by direnv via `tofu/.envrc` (see `.env.r2.example`)

OpenTofu state lives in the `homelab-tfstate` R2 bucket (see `tofu/backend.tf`), shared by local runs and CI.

## CI/CD

All jobs run on GitHub-hosted runners. Jobs that touch Proxmox join the tailnet as `tag:ci` and reach the LAN through the subnet router.

| Workflow | When | Does |
|---|---|---|
| Tofu CI | PRs and pushes to `main` touching `tofu/` | `fmt`, `validate`, TFLint; on same-repo PRs, `tofu plan` as a sticky comment. Never applies. |
| Tofu apply | Manually (Actions → Tofu apply) | Plans into the job summary; applies only if "apply" is ticked, and only on `main` |

Repository secrets:

| Secret | Value |
|---|---|
| `R2_ACCESS_KEY_ID`, `R2_SECRET_ACCESS_KEY`, `R2_ENDPOINT` | CI's R2 token and the `https://<account>.r2.cloudflarestorage.com` endpoint |
| `PROXMOX_ENDPOINT`, `PVE_ROOT_PASSWORD`, `GUEST_SSH_PUBLIC_KEY` | Same as `proxmox_endpoint`, `pve_root_password`, `ssh_public_key` in `terraform.tfvars` |
| `PVE_SSH_PRIVATE_KEY` | Private key of a CI-only keypair whose public key is in root's `authorized_keys` on the nodes |
| `PVE_SSH_KNOWN_HOSTS` | `ssh-keyscan` output for each node's IP, pinning their host keys |
| `TS_OAUTH_CLIENT_ID`, `TS_OAUTH_SECRET` | Tailscale OAuth client with the `auth_keys` write scope and tag `tag:ci` |
