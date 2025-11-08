
output "ip" {
  description = ""
  value       = try(libvirt_domain.this.network_interface.0.addresses.0, "")
}

output "username" {
  description = "default username"
  value       = var.username
}

output "user_password" {
  description = "default password"
  value       = local.passwd
  sensitive   = true
}