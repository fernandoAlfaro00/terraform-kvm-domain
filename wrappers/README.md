

```yaml
module "domain_wrapper" {
  source = "..//wrappers"

  defaults = { 
    keypair_name      = "examplekey.pub"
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
  }
  
}

output "wrapper" {
  description = "Map of outputs of a wrapper."
  value       = module.domain_wrapper
  sensitive = true
}

```