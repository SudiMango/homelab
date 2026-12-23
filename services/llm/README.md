# llm

Docker Compose stack for the `llm` LXC (VMID 121, `192.168.10.121`, pve02), deployed to `/opt/llm`.

- **Ollama**: runs the models on the GTX 1050 Ti (4 GB VRAM)
- **Open WebUI**: chat frontend for Ollama

## Setup

1. Create an NFS share `tank/data/llm` on pve01 and share it with `192.168.10.51` (pve02 host)
2. Set up the host GPU drivers: `make apply-pve02` (kernel module, see `pve02-nvidia.yml`)
3. Set up the LXC: `make apply-llm`
4. In Open Webui, connect to Ollama at `http://ollama:11434`
5. Models can be accessed and downloaded from Open WebUI once Ollama is connected