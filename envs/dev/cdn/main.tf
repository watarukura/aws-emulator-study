module "cdn" {
  source = "../../../modules/cdn"

  providers = {
    aws          = aws
    aws.virginia = aws.virginia
  }

  alb_arn                 = data.terraform_remote_state.compute.outputs.alb.arn
  alb_dns_name            = data.terraform_remote_state.compute.outputs.alb.application.dns_name
  application_domain_name = local.application_domain_name
  env                     = "dev"
  product                 = "emu"
}