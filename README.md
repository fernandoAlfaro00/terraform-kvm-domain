# Simple module to create KVM domain using terraform

## Example Usage

### Create a domain
```yaml
module "vm" {
    source            = "./terraform-kvm-vm-domain"
    name              = "vm_example"
    keypair_name      = "example.pub"
    password          = "1234"
    content_user_data = <<EOF 
    #!/bin/bash
    echo "Hola amigo" > $HOME/saludo
  EOF
  ip_static_default = "192.x.x.x"
}
```

### Create multiple domains using wrapper
```yaml
module "domain_wrapper" {
  source = "..//wrappers"

  defaults = { 
    keypair_name      = "example.pub"
    password          = "example"
  }

  items = {
    vm-one = {
      name              = "vm_one"
      hostname          =  "vm-example"     
      content_user_data = <<EOF 
      #!/bin/bash
      echo "Hola amigo" > $HOME/saludo
      EOF
      ip_static_default = "192.168.122.141"
    }

    vm-two = {
      name              = "vm_two"
    ....
  }
  
}

output "wrapper" {
  description = "Map of outputs of a wrapper."
  value       = module.domain_wrapper
  sensitive = true
}
```

## Requirements

| Name | Version |
|------|---------|
| <a name="requirement_libvirt"></a> [libvirt](#requirement\_libvirt) | 0.8.3 |

## Providers

| Name | Version |
|------|---------|
| <a name="provider_libvirt"></a> [libvirt](#provider\_libvirt) | 0.8.3 |
| <a name="provider_random"></a> [random](#provider\_random) | n/a |
| <a name="provider_template"></a> [template](#provider\_template) | n/a |

## Resources

| Name | Type |
|------|------|
| [libvirt_cloudinit_disk.commoninit](https://registry.terraform.io/providers/dmacvicar/libvirt/0.8.3/docs/resources/cloudinit_disk) | resource |
| [libvirt_domain.this](https://registry.terraform.io/providers/dmacvicar/libvirt/0.8.3/docs/resources/domain) | resource |
| [libvirt_volume.disk](https://registry.terraform.io/providers/dmacvicar/libvirt/0.8.3/docs/resources/volume) | resource |
| [random_password.password](https://registry.terraform.io/providers/hashicorp/random/latest/docs/resources/password) | resource |
| [template_cloudinit_config.config](https://registry.terraform.io/providers/hashicorp/template/latest/docs/data-sources/cloudinit_config) | data source |
| [template_file.init](https://registry.terraform.io/providers/hashicorp/template/latest/docs/data-sources/file) | data source |
| [template_file.init_network](https://registry.terraform.io/providers/hashicorp/template/latest/docs/data-sources/file) | data source |

## Inputs

| Name | Description | Type | Default | Required |
|------|-------------|------|---------|:--------:|
| <a name="input_autostart"></a> [autostart](#input\_autostart) | Whether the domain should be started automatically when the host boots | `bool` | `true` | no |
| <a name="input_content_user_data"></a> [content\_user\_data](#input\_content\_user\_data) | Content of the script or file that runs when a VM starts | `string` | `""` | no |
| <a name="input_disk_format"></a> [disk\_format](#input\_disk\_format) | COMMON | `string` | `"qcow2"` | no |
| <a name="input_hostname"></a> [hostname](#input\_hostname) | A hostname that will be assigned to this domain resource in this network | `string` | `""` | no |
| <a name="input_ip_static_default"></a> [ip\_static\_default](#input\_ip\_static\_default) | KVM default network IP address for domain | `string` | `""` | no |
| <a name="input_ip_static_lan"></a> [ip\_static\_lan](#input\_ip\_static\_lan) | LAN IP address for domain | `string` | `""` | no |
| <a name="input_keypair_name"></a> [keypair\_name](#input\_keypair\_name) | SSH key pair name | `string` | `""` | no |
| <a name="input_memory"></a> [memory](#input\_memory) | Maximum memory allocation in the specified unit. Default unit is KiB | `string` | `"8192"` | no |
| <a name="input_name"></a> [name](#input\_name) | Domain name. Must be unique on the host | `string` | `""` | no |
| <a name="input_password"></a> [password](#input\_password) | default user password, if it is empty, a random password will be generated | `string` | `""` | no |
| <a name="input_pool"></a> [pool](#input\_pool) | Name of the storage pool where the volumes will be created | `string` | `"default"` | no |
| <a name="input_qemu_agent"></a> [qemu\_agent](#input\_qemu\_agent) | Enable qemu-agent | `bool` | `true` | no |
| <a name="input_source_image_id"></a> [source\_image\_id](#input\_source\_image\_id) | base image path for the domain | `string` | `"/var/lib/libvirt/images/debian-13-genericcloud-amd64-template.qcow2"` | no |
| <a name="input_ssh_port"></a> [ssh\_port](#input\_ssh\_port) | SSH Port | `number` | `22` | no |
| <a name="input_subnet_by_default"></a> [subnet\_by\_default](#input\_subnet\_by\_default) | Enable the default KVM network in the domain | `bool` | `true` | no |
| <a name="input_subnet_by_lan"></a> [subnet\_by\_lan](#input\_subnet\_by\_lan) | Enable LAN network in the domain | `bool` | `false` | no |
| <a name="input_username"></a> [username](#input\_username) | default username, by default is admin | `string` | `"admin"` | no |
| <a name="input_vcpu"></a> [vcpu](#input\_vcpu) | Number of virtual CPUs | `string` | `"4"` | no |

## Outputs

| Name | Description |
|------|-------------|
| <a name="output_ip"></a> [ip](#output\_ip) | n/a |
| <a name="output_user_password"></a> [user\_password](#output\_user\_password) | default password |
| <a name="output_username"></a> [username](#output\_username) | default username |
