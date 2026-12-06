output "cloudfront_distribution_arn" {
  description = "The ARN of the CloudFront distribution."
  value       = aws_cloudfront_distribution.application.arn
}

output "cloudfront_distribution_domain_name" {
  description = "The domain name of the CloudFront distribution."
  value       = aws_cloudfront_distribution.application.domain_name
}

output "cloudfront_distribution_hosted_zone_id" {
  description = "The Route 53 hosted zone ID for the CloudFront distribution."
  value       = aws_cloudfront_distribution.application.hosted_zone_id
}

output "cloudfront_distribution_id" {
  description = "The ID of the CloudFront distribution."
  value       = aws_cloudfront_distribution.application.id
}

output "vpc_origin_id" {
  description = "The ID of the CloudFront VPC origin."
  value       = aws_cloudfront_vpc_origin.application.id
}

output "waf_web_acl_arn" {
  description = "The ARN of the CloudFront WAF web ACL."
  value       = aws_wafv2_web_acl.cloudfront.arn
}