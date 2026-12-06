resource "aws_route53_zone" "application" {
  name = local.application_domain_name
}

resource "aws_route53_record" "cloudfront" {
  for_each = toset(["A", "AAAA"])

  zone_id = aws_route53_zone.application.zone_id
  name    = local.application_domain_name
  type    = each.value

  alias {
    name                   = module.cdn.cloudfront_distribution_domain_name
    zone_id                = module.cdn.cloudfront_distribution_hosted_zone_id
    evaluate_target_health = false
  }
}

resource "aws_route53_record" "alb" {
  zone_id = aws_route53_zone.application.zone_id
  name    = local.alb_domain_name
  type    = "A"

  alias {
    name                   = data.aws_lb.application.dns_name
    zone_id                = data.aws_lb.application.zone_id
    evaluate_target_health = true
  }
}