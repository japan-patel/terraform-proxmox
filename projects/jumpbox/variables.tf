variable password {
    type = string
    description = "root password for lxc"
    sensitive = true
}

variable ipv4 {
    type = string
    description = "ipv4 in cidr notation for host"
}

variable gw_ip {
    type = string
    description = "gateway ip"
}

variable node_name {
    type = string
    description = "node name"
}

variable hostname {
    type = string
    description = "hostname of lxc"
}

variable interface {
    type = string
    description = "interface name"
}

variable bridge {
    type = string
    description = "bridge name"
}

variable storage {
    type = string
    description = "storage value in intiger"

}

