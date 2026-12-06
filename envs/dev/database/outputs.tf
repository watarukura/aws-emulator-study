output "postgresql_endpoint" {
  description = "The Aurora PostgreSQL cluster endpoint."
  value       = module.database.postgresql_endpoint
}

output "postgresql_master_user_secret_arn" {
  description = "The ARN of the Secrets Manager secret containing the generated database credentials."
  value       = module.database.postgresql_master_user_secret_arn
}

output "valkey_endpoint" {
  description = "The Valkey Serverless cache endpoint."
  value       = module.database.valkey_endpoint
}