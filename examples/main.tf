data "template_file" "this" {
  template = file("./scripts/install_docker.sh")
}

module "vm" {
  source            = "../modules/terraform-kvm-vm-domain"
  name              = var.name
  keypair_name      = var.keypair_name
  password          = var.password
  content_user_data = data.template_file.this.rendered
  ip_static_default = var.ip_static
}