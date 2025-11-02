# module "lb_one" {
#   source            = "../modules/terraform-kvm-vm-domain"
#   name              = "lb_one"
#   keypair_name      = "k3_keypair.pub"
#   password          = "hola"
#   content_user_data = data.template_file.lb_master.rendered
#   ip_static_default = "192.168.122.141"
# }

# module "lb_two" {
#   source            = "../modules/terraform-kvm-vm-domain"
#   name              = "lb_two"
#   keypair_name      = "k3_keypair.pub"
#   password          = "hola"
#   content_user_data = data.template_file.lb_slave.rendered
#   ip_static_default = "192.168.122.142"
# }

# module "controlplane_one" {
#   source            = "../modules/terraform-kvm-vm-domain"
#   name              = "controlplane_one"
#   keypair_name      = "k3_keypair.pub"
#   password          = "hola"
#   content_user_data = data.template_file.k3s_master_one.rendered
#   ip_static_default = "192.168.122.143"
#   depends_on        = [module.lb_one, module.lb_two]
# }

# module "controlplane_two" {
#   source            = "../modules/terraform-kvm-vm-domain"
#   name              = "controlplane_two"
#   keypair_name      = "k3_keypair.pub"
#   password          = "hola"
#   content_user_data = data.template_file.k3s_master_any.rendered
#   ip_static_default = "192.168.122.144"
#   depends_on        = [module.lb_one, module.lb_two]

# }

# module "controlplane_tree" {
#   source            = "../modules/terraform-kvm-vm-domain"
#   name              = "controlplane_tree"
#   keypair_name      = "k3_keypair.pub"
#   password          = "hola"
#   content_user_data = data.template_file.k3s_master_any.rendered
#   ip_static_default = "192.168.122.145"
#   depends_on        = [module.lb_one, module.lb_two]

# }

# module "node_one" {
#   source            = "../modules/terraform-kvm-vm-domain"
#   name              = "node_one"
#   keypair_name      = "k3_keypair.pub"
#   password          = "hola"
#   content_user_data = data.template_file.k3s_nodes.rendered
#   ip_static_default = "192.168.122.146"
#   depends_on        = [module.controlplane_one, module.controlplane_two, module.controlplane_tree]
  
# }

# module "node_two" {
#   source            = "../modules/terraform-kvm-vm-domain"
#   name              = "node_two"
#   keypair_name      = "k3_keypair.pub"
#   password          = "hola"
#   content_user_data = data.template_file.k3s_nodes.rendered
#   ip_static_default = "192.168.122.147"
#   depends_on        = [module.controlplane_one, module.controlplane_two, module.controlplane_tree]
# }
