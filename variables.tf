#COMMON


variable "disk_format" {
  description = ""
  default     = "qcow2"
}

variable "pool" {
  description = ""
  default     = "default"
}

variable "source_image_id" {
  description = ""
  default     = "/var/lib/libvirt/images/debian-13-genericcloud-amd64-template.qcow2"

}


# VM(S)
variable "name" {
  description = ""
  default     = ""
}

variable "content_user_data" {
  description = ""
  default     = ""
}

variable "memory" {
  description = ""
  default     = "8192"
}

variable "vcpu" {
  description = ""
  default     = "4"
}

variable "autostart" {
  description = ""
  default     = true
}

variable "hostname" {
  description = ""
  default     = ""
}

variable "keypair_name" {
  description = ""
  default     = ""
}

variable "username" {
  description = ""
  default     = "admin"
}

variable "password" {
  description = ""
  default     = ""
  sensitive   = true
}

variable "ssh_port" {
  description = ""
  default     = 22
}


variable "qemu_agent" {
  default = true
}

variable "ip_static_default" {
  default = ""
}


variable "subnet_by_default" {
  default = true

}

variable "subnet_by_lan" {
  default = false

}


variable "ip_static_lan" {
  default = ""
}