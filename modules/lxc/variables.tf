variable "node_name" {
  description = "Proxmox node name"
  type        = string
}

variable "hostname" {
  description = "Container hostname"
  type        = string
}

variable "ip" {
  description = "Static IP in CIDR notation e.g. 192.168.1.50/24 or dhcp"
  type        = string
}

variable "gw" {
  description = "Default gateway e.g. 192.168.1.1"
  type        = string
  default     = null
}

variable "ssh_key" {
  description = "SSH public key for root access"
  type        = string
}

variable "password" {
  description = "Root password for container"
  type        = string
  sensitive   = true
}

variable "network_interface" {
  description = "Network interface name inside container"
  type        = string
  default     = "eth0"
}

variable "bridge" {
  description = "Proxmox network bridge"
  type        = string
  default     = "vmbr0"
}

variable "storage" {
  description = "Proxmox storage ID e.g. local-lvm, local-zfs"
  type        = string
  default     = "local-lvm"
}

variable "size" {
  description = "Root disk size in GB"
  type        = number
  default     = 4
}

variable "ostemplate" {
  description = "LXC template e.g. local:vztmpl/alpine-3.22-default_20250617_amd64.tar.xz"
  type        = string
}

variable "ostype" {
  description = "OS type hint for LXC e.g. alpine, ubuntu, debian"
  type        = string
  default     = "alpine"
}

variable "memory" {
  description = "RAM in MB"
  type        = number
  default     = 512
}

variable "swap" {
  description = "Swap in MB"
  type        = number
  default     = 0
}

variable "cores" {
  description = "Number of CPU cores"
  type        = number
  default     = 1
}
