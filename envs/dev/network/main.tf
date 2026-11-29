module "network" {
  source = "../../../modules/network"

  account_id = data.aws_caller_identity.self.account_id
  env        = "dev"
  product    = "emu"

  vpc_cidr                   = "10.0.0.0/16"
  public_subnet_1a_cidr      = "10.0.1.0/24"
  public_subnet_1c_cidr      = "10.0.2.0/24"
  private_app_subnet_1a_cidr = "10.0.3.0/24"
  private_app_subnet_1c_cidr = "10.0.4.0/24"
  private_db_subnet_1a_cidr  = "10.0.5.0/24"
  private_db_subnet_1c_cidr  = "10.0.6.0/24"
}

data "aws_caller_identity" "self" {}
