resource "proxmox_virtual_environment_container" "lxc" {
  description = "Managed by Terraform"

  node_name = var.node_name
  start_on_boot = true

  # newer linux distributions require unprivileged user namespaces
  unprivileged = true
  features {
    nesting = true
  }

  initialization {
    hostname = var.hostname

    ip_config {
      ipv4 {
        address = var.ip
        gateway = var.gw
      }
    }

    user_account {
      keys = [var.ssh_key]
      password = var.password
    }
  }

  network_interface {
    name = var.network_interface
    bridge = var.bridge
  }

  disk {
    datastore_id = var.storage
    size         = var.size
  }

  operating_system {
    template_file_id = var.ostemplate
    # Or you can use a volume ID, as obtained from a "pvesm list <storage>"
    # template_file_id = "local:vztmpl/jammy-server-cloudimg-amd64.tar.gz"
    type = var.ostype
  }

  memory {
    dedicated = var.memory
    swap = var.swap
  }

  cpu {
    cores = var.cores

  }
}