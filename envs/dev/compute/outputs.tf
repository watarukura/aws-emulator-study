output "alb_arn" {
  description = "The ARN of the internal application load balancer."
  value       = module.compute.alb_arn
}

output "alb_dns_name" {
  description = "The DNS name of the internal application load balancer."
  value       = module.compute.alb_dns_name
}

output "alb_listener_arn" {
  description = "The ARN of the HTTP listener."
  value       = module.compute.alb_listener_arn
}

output "alb_target_group_arn" {
  description = "The ARN of the application target group."
  value       = module.compute.alb_target_group_arn
}

output "ecr_repository_arn" {
  description = "The ARN of the application ECR repository."
  value       = module.compute.ecr_repository_arn
}

output "ecr_repository_url" {
  description = "The URL of the application ECR repository."
  value       = module.compute.ecr_repository_url
}

output "ecs_cluster_arn" {
  description = "The ARN of the ECS cluster."
  value       = module.compute.ecs_cluster_arn
}

output "ecs_cluster_name" {
  description = "The name of the ECS cluster."
  value       = module.compute.ecs_cluster_name
}