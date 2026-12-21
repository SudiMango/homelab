# Placement

variable "node_name" {
  description = "Proxmox node to run the container on"
  type        = string
}

variable "vm_id" {
  type = number
}

# Identity

variable "hostname" {
  type = string
}

variable "description" {
  type    = string
  default = ""
}

# Resources

variable "cores" {
  type    = number
  default = 1
}

variable "memory" {
  description = "RAM in MiB"
  type        = number
  default     = 512
}

variable "swap" {
  description = "Swap in MiB"
  type        = number
  default     = 512
}

variable "disk_size" {
  description = "Root disk size in GiB"
  type        = number
  default     = 8
}

# Network

variable "ip" {
  description = "IPv4 address in CIDR notation, e.g. 192.168.10.6/24"
  type        = string
}

variable "dns_servers" {
  type    = list(string)
  default = ["1.1.1.1"]
}

# OS and features

variable "template_file_id" {
  type    = string
  default = "local:vztmpl/debian-13-standard_13.6-1_amd64.tar.zst"
}

variable "os_type" {
  type    = string
  default = "debian"
}

variable "unprivileged" {
  type    = bool
  default = true
}

variable "nesting" {
  description = "Needed for Docker inside the container"
  type        = bool
  default     = true
}

variable "devices" {
  description = "Host devices to pass through. gid is the group inside the container that owns the node (e.g. render)"
  type = list(object({
    path = string
    gid  = optional(number)
  }))
  default = []
}

variable "bind_mounts" {
  description = "Host paths to bind-mount into the container"
  type = list(object({
    host_path      = string
    container_path = string
  }))
  default = []
}

variable "start_on_boot" {
  type    = bool
  default = true
}

variable "ssh_public_keys" {
  type = list(string)
}
