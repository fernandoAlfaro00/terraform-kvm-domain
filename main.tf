resource "libvirt_volume" "os_image" {
  name   = local.name_os_image
  source = var.source_os_image
  pool   = var.pool
  format = var.disk_format
}

# Configure cloud-init 
resource "random_password" "password" {
  count =  length(var.vm_password) > 0 ?  0 : 1
  length           = 12
  special          = false   # sin caracteres raros
  upper            = true    # mayúsculas
  lower            = true    # minúsculas
  numeric           = true    # números
  override_special = "_-"    # si quisieras algunos símbolos simples
}

# https://registry.terraform.io/providers/hashicorp/template/latest/docs/data-sources/file
# https://registry.terraform.io/providers/hashicorp/template/latest/docs/data-sources/cloudinit_config

data "template_file" "init" {
  template = local.cloud_init_base

  vars = {
    hostname            = var.vm_hostname
    default_user_name   = var.vm_username
    default_user_passwd = bcrypt(local.passwd)
    public_key          = file("${path.root}/${var.vm_keypair_name}")
    ssh_port            = var.ssh_port
  }
}

data "template_file" "init_network" {
  template = local.cloud_init_network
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
  name      = "${var.vm_name}-init.iso"
  pool      = var.pool
  user_data = data.template_cloudinit_config.config.rendered
  network_config = data.template_file.init_network.rendered
  
}

# VM image 
resource "libvirt_volume" "vm_disk" {
  name           = "${var.vm_name}.${var.disk_format}"
  pool           = var.pool
  base_volume_id = libvirt_volume.os_image.id
  format         = var.disk_format
}

resource "libvirt_domain" "this" {
  name       = var.vm_name
  memory     = var.vm_memory
  vcpu       = var.vm_vcpu
  qemu_agent = var.qemu_agent

  disk {
    volume_id = libvirt_volume.vm_disk.id
  }

  cloudinit = libvirt_cloudinit_disk.commoninit.id

  console {
    type        = "pty"
    target_port = "0"
    target_type = "serial"
  }

  autostart = var.vm_autostart
  # network_interface {
  #   bridge = "br0"
  #   addresses = [ "192.168.1.112" ]
  #   wait_for_lease = true 
  # }
  
  network_interface {
    network_name   = "default"
    wait_for_lease = true
  }

  # network_interface {
  #   bridge         = "br0"
  #   wait_for_lease = true
  # }
}


