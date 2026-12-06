data "aws_route53_zone" "application" {
  name = var.application_domain_name
}

resource "aws_route53_record" "alb" {
  zone_id = data.aws_route53_zone.application.zone_id
  name    = var.alb_domain_name
  type    = "A"

  alias {
    name                   = aws_lb.this.dns_name
    zone_id                = aws_lb.this.zone_id
    evaluate_target_health = true
  }
}