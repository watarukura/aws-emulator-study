resource "aws_elasticache_serverless_cache" "valkey" {
  name                     = "${var.env}-${var.product}-valkey"
  description              = "Valkey Serverless cache for ${var.env}-${var.product}."
  engine                   = "valkey"
  major_engine_version     = var.valkey_major_engine_version
  subnet_ids               = var.database_subnet_ids
  security_group_ids       = [aws_security_group.valkey.id]
  daily_snapshot_time      = "17:00"
  snapshot_retention_limit = 7
}