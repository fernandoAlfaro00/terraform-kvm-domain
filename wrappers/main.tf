module "wrapper" {
  source = "../"
  for_each        = var.items
  disk_format     = try(each.value.disk_format, var.defaults.disk_format,"qcow2")
  pool            = try(each.value.pool, var.defaults.pool,"default")
  source_image_id = try(each.value.source_image_id, var.defaults.source_image_id, "/var/lib/libvirt/images/debian-13-genericcloud-amd64-template.qcow2")
  name              = try(each.value.name, var.defaults.name,null)
  content_user_data = try(each.value.content_user_data, var.defaults.content_user_data,null)
  memory            = try(each.value.memory, var.defaults.memory,8192)
  vcpu              = try(each.value.vcpu, var.defaults.vcpu,4)
  autostart         = try(each.value.autostart, var.defaults.autostart,true)
  hostname          = try(each.value.hostname, "")
  keypair_name      = try(each.value.keypair_name, var.defaults.keypair_name, null)
  username          = try(each.value.username, var.defaults.username, "admin")
  password          = try(each.value.password, var.defaults.password,null)
  ssh_port          = try(each.value.ssh_port, var.defaults.ssh_port, 22)
  qemu_agent        = try(each.value.qemu_agent, var.defaults.qemu_agent,true)
  ip_static_default = try(each.value.ip_static_default, null)
  subnet_by_default = try(each.value.subnet_by_default, var.defaults.subnet_by_default, true)
  subnet_by_lan     = try(each.value.subnet_by_lan, false)
  ip_static_lan     = try(each.value.ip_static_lan, null)

}


