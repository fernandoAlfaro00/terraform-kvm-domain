
output "vm_ip" {
  description = ""
  value       = try(libvirt_domain.this.network_interface.0.addresses.0, "")
}

output "vm_username" {
  description = ""
  value       = var.vm_username
}

output "vm_passwd" {
  description = ""
  value       = local.passwd
  sensitive   = true
}