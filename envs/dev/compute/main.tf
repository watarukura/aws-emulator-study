module "compute" {
  source = "../../../modules/compute"

  application_port = 80
  application_subnet_ids = [
    data.aws_subnet.private_app_1a.id,
    data.aws_subnet.private_app_1c.id,
  ]
  env                     = "dev"
  product                 = "emu"
  vpc_cidr                = data.aws_vpc.dev.cidr_block
  vpc_id                  = data.aws_vpc.dev.id
  alb_domain_name         = "emu.example.com"
  application_domain_name = "alb.emu.example.com"
}