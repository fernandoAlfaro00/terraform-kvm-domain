#COMMON
variable "pool" {
  description = ""
  default     = "default"
}

variable "source_os_image" {
  description = ""
  default     = "/home/akira/Documentos/IaC_media_center/debian-13-genericcloud-amd64-template.qcow2"

}

variable "name_os_image" {
  description = ""
  default     = ""
}

variable "disk_format" {
  description = ""
  default     = "qcow2"
}

# VM(S)
variable "vm_name" {
  description = ""
  default     = ""
}

variable "content_user_data" {
  description = ""
  default     = ""
}

variable "vm_memory" {
  description = ""
  default     = "8192"
}

variable "vm_vcpu" {
  description = ""
  default     = "4"
}

variable "vm_autostart" {
  description = ""
  default     = true
}

variable "vm_hostname" {
  description = ""
  default     = ""
} 

variable "vm_keypair_name" {
  description = ""
  default     = ""
}

variable "vm_username" {
  description = ""
  default     = "admin"
}

variable "vm_password" {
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

variable "ip_static" {
  default = ""
}