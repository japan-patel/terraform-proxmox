module "lxc" {
    source = "../../modules/lxc"
    node_name = var.node_name
    hostname = var.hostname
    ip = var.ipv4
    gw = var.gw_ip
    ssh_key = file("~/.ssh/ssh_key.pub")
    password = var.password   #provided with TF_VAR_password environment variable
    network_interface = var.interface
    bridge = var.bridge
    storage = var.storage
    size = 2
    ostemplate = "local:vztmpl/alpine-3.22-default_20250617_amd64.tar.xz"
    ostype = "alpine"
    memory = 200
    swap = 0
    cores = 1
}