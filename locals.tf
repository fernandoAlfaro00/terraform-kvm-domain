# Local OS image base 
locals {
  name_os_image = length(var.name_os_image) > 0 ? var.name_os_image : basename(var.source_os_image)
  passwd        = length(var.vm_password) > 0 ? var.vm_password : random_password.password.0.result
  cloud_init_base = file("${path.module}/config/cloud_user_data_base.tpl")
  cloud_init_network = file("${path.module}/config/cloud_network_base.tpl")

}