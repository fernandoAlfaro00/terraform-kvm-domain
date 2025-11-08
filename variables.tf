#COMMON
variable "disk_format" {
  description = ""
  default     = "qcow2"
}

variable "pool" {
  description = "Name of the storage pool where the volumes will be created"
  default     = "default"
}

variable "source_image_id" {
  description = "base image path for the domain"
  default     = "/var/lib/libvirt/images/debian-13-genericcloud-amd64-template.qcow2"

}

# VM(S)
variable "name" {
  description = "Domain name. Must be unique on the host"
  default     = ""
}

variable "content_user_data" {
  description = "Content of the script or file that runs when a VM starts"
  default     = ""
}

variable "memory" {
  description = "Maximum memory allocation in the specified unit. Default unit is KiB"
  default     = "8192"
}

variable "vcpu" {
  description = "Number of virtual CPUs"
  default     = "4"
}

variable "autostart" {
  description = "Whether the domain should be started automatically when the host boots"
  default     = true
}

variable "hostname" {
  description = "A hostname that will be assigned to this domain resource in this network"
  default     = ""
}

variable "keypair_name" {
  description = "SSH key pair name"
  default     = ""
}

variable "username" {
  description = "default username, by default is admin"
  default     = "admin"
}

variable "password" {
  description = "default user password, if it is empty, a random password will be generated"
  default     = ""
  sensitive   = true
}

variable "ssh_port" {
  description = "SSH Port"
  default     = 22
}


variable "qemu_agent" {
  description = "Enable qemu-agent"
  default     = true
}

variable "ip_static_default" {
  description = "KVM default network IP address for domain"
  default     = ""
}

variable "subnet_by_default" {
  description = "Enable the default KVM network in the domain"
  default     = true

}

variable "subnet_by_lan" {
  description = "Enable LAN network in the domain"
  default     = false
}

variable "ip_static_lan" {
  description = "LAN IP address for domain"
  default     = ""
}
