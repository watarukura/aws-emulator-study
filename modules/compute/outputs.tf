output "alb_arn" {
  description = "The ARN of the internal application load balancer."
  value       = aws_lb.this.arn
}

output "alb_dns_name" {
  description = "The DNS name of the internal application load balancer."
  value       = aws_lb.this.dns_name
}

output "alb_listener_arn" {
  description = "The ARN of the HTTP listener."
  value       = aws_lb_listener.https.arn
}

output "alb_target_group_arn" {
  description = "The ARN of the application target group."
  value       = aws_lb_target_group.application.arn
}

output "ecr_repository_arn" {
  description = "The ARN of the application ECR repository."
  value       = aws_ecr_repository.application.arn
}

output "ecr_repository_url" {
  description = "The URL of the application ECR repository."
  value       = aws_ecr_repository.application.repository_url
}

output "ecs_cluster_arn" {
  description = "The ARN of the ECS cluster."
  value       = aws_ecs_cluster.this.arn
}

output "ecs_cluster_name" {
  description = "The name of the ECS cluster."
  value       = aws_ecs_cluster.this.name
}