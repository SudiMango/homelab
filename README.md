# Homelab

A small two-node Proxmox cluster in a 10" rack, with a Raspberry Pi as the qdevice. pve01 runs the core services, pve02 runs some heavier and experimental stuff. Infrastructure is managed with OpenTofu and Ansible, and the services run as Docker Compose stacks.

<p align="center">
  <img src="docs/images/rack.jpg" alt="Rack" width="350">
</p>

## Topology

```mermaid
---
config:
  layout: elk
  flowchart:
    wrappingWidth: 320
    nodeSpacing: 40
    rankSpacing: 35
---
flowchart TB
    router[Router]
    switch[Switch]
    router --- switch

    subgraph pve01["pve01 @192.168.10.50"]
        direction TB
        nfs[(NFS share)]
        gateway["<b>100 gateway</b> (LXC)<div style='margin-top:8px;opacity:0.65'>caddy, tailscale, pihole</div>"]
        monitor["<b>101 monitor</b> (LXC)<div style='margin-top:8px;opacity:0.65'>grafana, prometheus, alertmanager<br/>uptime kuma, homarr</div>"]
        seafile["<b>102 seafile</b> (LXC)"]
        immich["<b>103 immich</b> (LXC)"]
        vault["<b>104 vault</b> (LXC)<div style='margin-top:8px;opacity:0.65'>vaultwarden, infisical</div>"]
        k3smaster["<b>110 k3s-master</b> (VM)<div style='margin-top:8px;opacity:0.65'>k3s control plane</div>"]
        k3sworker1["<b>111 k3s-worker-01</b> (VM)<div style='margin-top:8px;opacity:0.65'>k3s worker</div>"]
        nfs ~~~ gateway ~~~ monitor ~~~ seafile ~~~ immich ~~~ vault ~~~ k3smaster ~~~ k3sworker1
    end

    subgraph pve02["pve02 @192.168.10.51"]
        direction TB
        media["<b>120 media</b> (VM)<div style='margin-top:8px;opacity:0.65'>jellyfin, aurral, *arr stack</div>"]
        llm["<b>121 llm</b> (LXC)<div style='margin-top:8px;opacity:0.65'>ollama, open webui</div>"]
        k3sworker2["<b>130 k3s-worker-02</b> (VM)<div style='margin-top:8px;opacity:0.65'>k3s worker</div>"]
        media ~~~ llm ~~~ k3sworker2
    end

    rpi["<b>rpi</b> @192.168.10.55<div style='margin-top:8px;opacity:0.65'>qdevice</div>"]

    hdd[("<b>HDD bay</b><div style='margin-top:8px;opacity:0.65'>2 x 3TB HDD<br/>ZFS mirror</div>")]

    switch --- pve01
    switch --- pve02
    switch --- rpi
    pve01 -- USB --- hdd
```

## Hardware specs

| Node | Hardware | CPU | RAM | GPU | Storage |
|---|---|---|---|---|---|
| pve01 | Lenovo ThinkCentre Tiny M720q | Intel Core i5-8500T | 16 GB DDR4 | n/a | 240 GB SSD (boot) |
| pve02 | ASUS ROG Strix GL503GE | Intel Core i7-8750H | 16 GB DDR4 | GTX 1050 Ti | 128 GB SSD (boot), 1 TB 2.5" HDD |
| rpi | Raspberry Pi Model B Rev 2 | ARM1176JZF-S | 512 MB | n/a | 32 GB SD card |

## Repo layout

| Path | Contents |
|---|---|
| [tofu/](tofu/) | OpenTofu: Proxmox LXCs and VMs |
| [ansible/](ansible/) | Ansible: host and service configuration |
| [services/](services/) | Docker Compose stacks, one folder per service |
| [Makefile](Makefile) | `plan` / `apply` shortcuts for tofu and ansible |
