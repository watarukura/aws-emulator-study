variable "alb_arn" {
  description = "The ARN of the internal application load balancer used as the CloudFront origin."
  type        = string
}

variable "alb_dns_name" {
  description = "The DNS name of the internal application load balancer."
  type        = string
}

variable "application_domain_name" {
  description = "Application Domain name."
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
