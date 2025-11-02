# Local OS image base 
locals {
  passwd                       = length(var.password) > 0 ? var.password : random_password.password.0.result
  cloud_init_base              = file("${path.module}/config/cloud_user_data_base.tpl")
  cloud_init_network           = file("${path.module}/config/cloud_network_base.tpl")
  ip_default_with_prefixlength = "${var.ip_static_default}/24"
  config_ip_static_default     = length(var.ip_static_default) > 0 && var.subnet_by_default ? true : false
  hostname                     = length(var.hostname) > 0 ?  var.hostname : replace(var.name, "_", "-")
}