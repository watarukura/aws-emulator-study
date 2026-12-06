module "cdn" {
  source = "../../../modules/cdn"

  providers = {
    aws          = aws
    aws.virginia = aws.virginia
  }

  alb_arn                    = data.aws_lb.application.arn
  alb_dns_name               = data.aws_lb.application.dns_name
  cloudfront_certificate_arn = aws_acm_certificate_validation.cloudfront.certificate_arn
  custom_domain_name         = local.application_domain_name
  env                        = "dev"
  product                    = "emu"
}