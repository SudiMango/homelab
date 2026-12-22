# Homelab

<p align="center">
  <img src="docs/images/rack.jpg" alt="Rack" width="300">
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
        monitor["<b>101 monitor</b> (LXC)<div style='margin-top:8px;opacity:0.65'>grafana, prometheus, alertmanager<br/>uptime kuma, homepage</div>"]
        seafile["<b>102 seafile</b> (LXC)"]
        immich["<b>103 immich</b> (LXC)"]
        vault["<b>104 vault</b> (LXC)<div style='margin-top:8px;opacity:0.65'>vaultwarden, infisical</div>"]
        nfs ~~~ gateway ~~~ monitor ~~~ seafile ~~~ immich ~~~ vault
    end

    subgraph pve02["pve02 @192.168.10.51"]
        direction TB
        media["<b>120 media</b> (VM)<div style='margin-top:8px;opacity:0.65'>jellyfin, aurral, *arr stack</div>"]
        llm["<b>121 llm</b> (LXC)<div style='margin-top:8px;opacity:0.65'>ollama, open webui</div>"]
        media ~~~ llm
    end

    rpi["<b>rpi</b> @192.168.10.55<div style='margin-top:8px;opacity:0.65'>qdevice</div>"]

    hdd[("<b>HDD bay</b><div style='margin-top:8px;opacity:0.65'>2 x 3TB HDD<br/>ZFS mirror</div>")]

    switch --- pve01
    switch --- pve02
    switch --- rpi
    pve01 -- USB --- hdd
```