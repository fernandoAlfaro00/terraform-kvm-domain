

# Configure cloud-init 
resource "random_password" "password" {
  count            = length(var.password) > 0 ? 0 : 1
  length           = 12
  special          = false # sin caracteres raros
  upper            = true  # mayúsculas
  lower            = true  # minúsculas
  numeric          = true  # números
  override_special = "_-"  # si quisieras algunos símbolos simples
}

data "template_file" "init" {
  template = local.cloud_init_base

  vars = {
    hostname            = local.hostname
    default_user_name   = var.username
    default_user_passwd = bcrypt(local.passwd)
    public_key          = file("${path.root}/${var.keypair_name}")
    ssh_port            = var.ssh_port
  }
}

data "template_file" "init_network" {

  count    = local.config_ip_static_default ? 1 : 0
  template = local.cloud_init_network
  
  vars = {
    ip_static = local.ip_default_with_prefixlength
  }
}

data "template_cloudinit_config" "config" {
  gzip          = false
  base64_encode = false
  part {
    filename     = "user-data"
    content_type = "text/cloud-config"
    content      = data.template_file.init.rendered
  }

  part {
    content_type = "text/x-shellscript"
    content      = var.content_user_data
  }
}

# cloud-init image with configurations
resource "libvirt_cloudinit_disk" "commoninit" {
  name           = "${var.name}-init.iso"
  pool           = var.pool
  user_data      = data.template_cloudinit_config.config.rendered
  network_config = local.config_ip_static_default ? data.template_file.init_network.0.rendered : null

}

# VM image 
resource "libvirt_volume" "disk" {
  name = "${var.name}.${var.disk_format}"
  pool = var.pool
  # base_volume_id = libvirt_volume.os_image.id
  base_volume_id = var.source_image_id
  format         = var.disk_format
}

resource "libvirt_domain" "this" {
  name       = var.name
  memory     = var.memory
  vcpu       = var.vcpu
  qemu_agent = var.qemu_agent

  disk {
    volume_id = libvirt_volume.disk.id
  }

  cloudinit = libvirt_cloudinit_disk.commoninit.id

  console {
    type        = "pty"
    target_port = "0"
    target_type = "serial"
  }

  autostart = var.autostart

  dynamic "network_interface" {
    for_each = var.subnet_by_lan ? [1] : []
    content {
      bridge         = "br0"
      addresses      = ["${var.ip_static_lan}"]
      wait_for_lease = true
    }
  }

  dynamic "network_interface" {
    for_each = var.subnet_by_default ? [1] : []
    content {
      network_name   = "default"
      wait_for_lease = true
    }
  }
}


