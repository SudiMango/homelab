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
- `tofu/*.tfstate*`: OpenTofu state, can contain secrets, so back it up
