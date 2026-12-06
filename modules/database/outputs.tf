output "postgresql_endpoint" {
  description = "The Aurora PostgreSQL cluster endpoint."
  value       = aws_rds_cluster.postgresql.endpoint
}

output "postgresql_master_user_secret_arn" {
  description = "The ARN of the Secrets Manager secret containing the generated database credentials."
  value       = aws_rds_cluster.postgresql.master_user_secret[0].secret_arn
}

output "valkey_endpoint" {
  description = "The Valkey Serverless cache endpoint."
  value       = aws_elasticache_serverless_cache.valkey.endpoint[0].address
}