data "aws_lb" "application" {
  name = "dev-emu-alb"
}

data "aws_route53_zone" "application" {
  name = local.application_domain_name
}
