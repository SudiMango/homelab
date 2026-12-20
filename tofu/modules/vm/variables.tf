# Placement

variable "node_name" {
  description = "Proxmox node to run the VM on"
  type        = string
}

variable "vm_id" {
  type = number
}

# Identity

variable "name" {
  description = "VM name, also used as the guest hostname by cloud-init"
  type        = string
}

variable "description" {
  type    = string
  default = ""
}

variable "tags" {
  type    = list(string)
  default = []
}

# Resources

variable "cores" {
  type    = number
  default = 2
}

variable "cpu_type" {
  description = "host gives the guest every CPU feature; use x86-64-v2-AES if you need live migration between different CPUs"
  type        = string
  default     = "host"
}

variable "memory" {
  description = "RAM in MiB"
  type        = number
  default     = 2048
}

variable "disk_size" {
  type    = number
  default = 16
}

variable "pci_devices" {
  type = list(object({
    id      = optional(string)
    mapping = optional(string)
    pcie    = optional(bool, true)
  }))
  default = []
}

# Image

variable "image_file_id" {
  type = string
}

# Network

variable "ip" {
  description = "IPv4 address in CIDR notation, e.g. 192.168.10.10/24"
  type        = string
}

variable "dns_servers" {
  type    = list(string)
  default = ["1.1.1.1"]
}

# Cloud-init

variable "vendor_data_file_id" {
  type    = string
  default = null
}

# Access

variable "username" {
  description = "Default user created by cloud-init"
  type        = string
  default     = "ubuntu"
}

variable "ssh_public_keys" {
  type = list(string)
}

# Behaviour

variable "agent" {
  description = "Enable the QEMU guest agent. Only turn on when the guest installs qemu-guest-agent (e.g. via vendor-data), or tofu waits for it until it times out"
  type        = bool
  default     = false
}

variable "start_on_boot" {
  type    = bool
  default = true
}
