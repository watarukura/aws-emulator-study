resource "aws_cloudfront_vpc_origin" "application" {
  vpc_origin_endpoint_config {
    name                   = "${var.env}-${var.product}-alb"
    arn                    = var.alb_arn
    http_port              = 80
    https_port             = 443
    origin_protocol_policy = "https-only"

    origin_ssl_protocols {
      items    = ["TLSv1.2"]
      quantity = 1
    }
  }

  timeouts {
    create = "30m"
  }

  tags = {
    Name = "${var.env}-${var.product}-vpc-origin"
  }
}

# trivy:ignore:AWS-0010 Dev environment; no access log bucket is provisioned for this distribution.
resource "aws_cloudfront_distribution" "application" {
  enabled         = true
  is_ipv6_enabled = true
  comment         = "${var.env}-${var.product} application distribution"
  web_acl_id      = aws_wafv2_web_acl.cloudfront.arn
  aliases         = [var.application_domain_name]

  origin {
    domain_name = var.alb_dns_name
    origin_id   = "${var.env}-${var.product}-alb"

    vpc_origin_config {
      vpc_origin_id = aws_cloudfront_vpc_origin.application.id
    }
  }

  default_cache_behavior {
    target_origin_id       = "${var.env}-${var.product}-alb"
    viewer_protocol_policy = "redirect-to-https"
    allowed_methods        = ["GET", "HEAD", "OPTIONS", "PUT", "POST", "PATCH", "DELETE"]
    cached_methods         = ["GET", "HEAD", "OPTIONS"]
    compress               = true
    min_ttl                = 0
    default_ttl            = 0
    max_ttl                = 0

    forwarded_values {
      query_string = true
      headers      = ["*"]

      cookies {
        forward = "all"
      }
    }
  }

  restrictions {
    geo_restriction {
      restriction_type = "none"
    }
  }

  viewer_certificate {
    acm_certificate_arn      = aws_acm_certificate.cloudfront.arn
    minimum_protocol_version = "TLSv1.2_2021"
    ssl_support_method       = "sni-only"
  }

  tags = {
    Name = "${var.env}-${var.product}-cdn"
  }
}