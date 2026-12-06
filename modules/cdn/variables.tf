variable "alb_arn" {
  description = "The ARN of the internal application load balancer used as the CloudFront origin."
  type        = string
}

variable "alb_dns_name" {
  description = "The DNS name of the internal application load balancer."
  type        = string
}

variable "cloudfront_certificate_arn" {
  description = "The ARN of the ACM certificate for the CloudFront custom domain."
  type        = string
}

variable "custom_domain_name" {
  description = "The custom domain name for the CloudFront distribution."
  type        = string
}

variable "env" {
  description = "Environment name."
  type        = string
}

variable "product" {
  description = "Product name."
  type        = string
}