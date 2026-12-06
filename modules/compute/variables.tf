variable "application_port" {
  description = "Port used by the application target group and ALB listener."
  type        = number
}

variable "application_subnet_ids" {
  description = "Private subnet IDs for the ALB."
  type        = list(string)
}

variable "env" {
  description = "Environment name."
  type        = string
}

variable "product" {
  description = "Product name."
  type        = string
}

variable "vpc_cidr" {
  description = "CIDR block of the VPC allowed to access the internal ALB."
  type        = string
}

variable "vpc_id" {
  description = "VPC ID where the ALB and ECS cluster are deployed."
  type        = string
}

variable "alb_domain_name" {
  description = "ALB domain name"
  type        = string
}

variable "application_domain_name" {
  description = "Application domain name"
  type        = string
}
