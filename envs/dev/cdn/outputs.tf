output "cloudfront_distribution_arn" {
  description = "The ARN of the CloudFront distribution."
  value       = module.cdn.cloudfront_distribution_arn
}

output "cloudfront_distribution_domain_name" {
  description = "The domain name of the CloudFront distribution."
  value       = module.cdn.cloudfront_distribution_domain_name
}

output "cloudfront_custom_domain_name" {
  description = "The custom domain name of the CloudFront distribution."
  value       = local.application_domain_name
}

output "cloudfront_distribution_id" {
  description = "The ID of the CloudFront distribution."
  value       = module.cdn.cloudfront_distribution_id
}

output "alb_custom_domain_name" {
  description = "The custom DNS name registered for the internal ALB."
  value       = local.alb_domain_name
}

output "route53_name_servers" {
  description = "Name servers to delegate the emu.example.com hosted zone."
  value       = aws_route53_zone.application.name_servers
}

output "vpc_origin_id" {
  description = "The ID of the CloudFront VPC origin."
  value       = module.cdn.vpc_origin_id
}

output "waf_web_acl_arn" {
  description = "The ARN of the CloudFront WAF web ACL."
  value       = module.cdn.waf_web_acl_arn
}