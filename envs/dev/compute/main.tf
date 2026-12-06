module "compute" {
  source = "../../../modules/compute"

  application_port        = 80
  application_subnet_ids  = data.terraform_remote_state.network.outputs.private_app_subnet_ids
  env                     = "dev"
  product                 = "emu"
  vpc_cidr                = data.terraform_remote_state.network.outputs.vpc_cidr
  vpc_id                  = data.terraform_remote_state.network.outputs.vpc_id
  alb_domain_name         = "alb.emu.example.com"
  application_domain_name = "emu.example.com"
}