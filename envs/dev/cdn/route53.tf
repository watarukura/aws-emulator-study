resource "aws_route53_record" "cloudfront" {
  for_each = toset(["A", "AAAA"])

  zone_id = data.aws_route53_zone.application.zone_id
  name    = local.application_domain_name
  type    = each.value

  alias {
    name                   = module.cdn.cloudfront_distribution_domain_name
    zone_id                = module.cdn.cloudfront_distribution_hosted_zone_id
    evaluate_target_health = false
  }
}
