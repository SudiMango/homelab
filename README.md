# Homelab

![Rack](docs/images/rack.jpg)

## Topology

```mermaid
flowchart TB
    router[Router]
    switch[TP-Link 8-port switch]
    router --- switch

    subgraph pve01["pve01 · 192.168.10.50"]
        nfs[(NFS share)]
        gateway["100 gateway<br/>caddy · tailscale · pihole"]
        monitor["101 monitor<br/>grafana · prometheus · alertmanager<br/>uptime kuma · homepage"]
        seafile["102 seafile"]
        immich["103 immich"]
        vault["104 vault<br/>vaultwarden · infisical"]
    end

    subgraph pve02["pve02 · 192.168.10.51"]
        media["120 media<br/>jellyfin · aurral · *arr stack"]
        llm["121 llm<br/>ollama · open webui"]
    end

    rpi["Raspberry Pi · 192.168.10.55<br/>qdevice"]

    switch --- pve01
    switch --- pve02
    switch --- rpi
```

## Hosts

| Host | IP | Role | Guests |
|---|---|---|---|
| pve01 | 192.168.10.50 | Proxmox node, NFS share | gateway (100), monitor (101), seafile (102), immich (103), vault (104) |
| pve02 | 192.168.10.51 | Proxmox node | media (120), llm (121) |
| rpi | 192.168.10.55 | Proxmox cluster qdevice | none |
