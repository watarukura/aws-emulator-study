resource "aws_wafv2_web_acl" "cloudfront" {
  provider = aws.virginia

  name        = "${var.env}-${var.product}-cdn"
  description = "Protect the ${var.env}-${var.product} CloudFront distribution."
  scope       = "CLOUDFRONT"

  default_action {
    allow {}
  }

  rule {
    name     = "AWSManagedRulesCommonRuleSet"
    priority = 1

    override_action {
      none {}
    }

    statement {
      managed_rule_group_statement {
        name        = "AWSManagedRulesCommonRuleSet"
        vendor_name = "AWS"
      }
    }

    visibility_config {
      cloudwatch_metrics_enabled = true
      metric_name                = "${var.env}-${var.product}-common-rules"
      sampled_requests_enabled   = true
    }
  }

  visibility_config {
    cloudwatch_metrics_enabled = true
    metric_name                = "${var.env}-${var.product}-cdn-waf"
    sampled_requests_enabled   = true
  }

  tags = {
    Name = "${var.env}-${var.product}-cdn-waf"
  }
}