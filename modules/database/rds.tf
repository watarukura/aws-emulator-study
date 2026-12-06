resource "aws_db_subnet_group" "this" {
  name       = "${var.env}-${var.product}-database"
  subnet_ids = var.database_subnet_ids

  tags = {
    Name = "${var.env}-${var.product}-database-subnet-group"
  }
}

resource "aws_kms_key" "postgresql" {
  description             = "${var.env}-${var.product} Aurora PostgreSQL encryption key."
  deletion_window_in_days = 7
  enable_key_rotation     = true

  tags = {
    Name = "${var.env}-${var.product}-postgresql"
  }
}

resource "aws_rds_cluster" "postgresql" {
  cluster_identifier          = "${var.env}-${var.product}-postgresql"
  database_name               = "app"
  engine                      = "aurora-postgresql"
  master_username             = var.master_username
  manage_master_user_password = true
  db_subnet_group_name        = aws_db_subnet_group.this.name
  vpc_security_group_ids      = [aws_security_group.postgresql.id]
  availability_zones          = var.database_availability_zones
  kms_key_id                  = aws_kms_key.postgresql.arn
  storage_encrypted           = true
  backup_retention_period     = 7
  preferred_backup_window     = "18:00-18:30"
  copy_tags_to_snapshot       = true
  deletion_protection         = var.deletion_protection
  skip_final_snapshot         = var.skip_final_snapshot

  tags = {
    Name = "${var.env}-${var.product}-postgresql"
  }
}

resource "aws_rds_cluster_instance" "postgresql" {
  for_each = toset(var.database_availability_zones)

  identifier                 = "${var.env}-${var.product}-postgresql-${each.value}"
  cluster_identifier         = aws_rds_cluster.postgresql.id
  instance_class             = var.database_instance_class
  engine                     = aws_rds_cluster.postgresql.engine
  availability_zone          = each.value
  publicly_accessible        = false
  auto_minor_version_upgrade = true

  tags = {
    Name = "${var.env}-${var.product}-postgresql-${each.value}"
  }
}