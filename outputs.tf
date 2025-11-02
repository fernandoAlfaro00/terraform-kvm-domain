
output "ip" {
  description = ""
  value       = try(libvirt_domain.this.network_interface.0.addresses.0, "")
}

output "username" {
  description = ""
  value       = var.username
}

output "passwd" {
  description = ""
  value       = local.passwd
  sensitive   = true
}