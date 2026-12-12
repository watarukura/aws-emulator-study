resource "aws_route53_record" "cloudfront" {
  for_each = toset(["A", "AAAA"])

  zone_id = data.aws_route53_zone.application.zone_id
  name    = var.application_domain_name
  type    = each.value

  alias {
    name                   = aws_cloudfront_distribution.application.domain_name
    zone_id                = aws_cloudfront_distribution.application.hosted_zone_id
    evaluate_target_health = false
  }
}
