resource "aws_security_group" "postgresql" {
  name        = "${var.env}-${var.product}-postgresql-sg"
  description = "Allow PostgreSQL access from application subnets."
  vpc_id      = var.vpc_id

  tags = {
    Name = "${var.env}-${var.product}-postgresql-sg"
  }
}

resource "aws_vpc_security_group_ingress_rule" "postgresql" {
  for_each = toset(var.application_subnet_cidrs)

  security_group_id = aws_security_group.postgresql.id
  cidr_ipv4         = each.value
  description       = "PostgreSQL from application subnet ${each.value}."
  from_port         = 5432
  ip_protocol       = "tcp"
  to_port           = 5432
}

resource "aws_security_group" "valkey" {
  name        = "${var.env}-${var.product}-valkey-sg"
  description = "Allow Valkey access from application subnets."
  vpc_id      = var.vpc_id

  tags = {
    Name = "${var.env}-${var.product}-valkey-sg"
  }
}

resource "aws_vpc_security_group_ingress_rule" "valkey" {
  for_each = toset(var.application_subnet_cidrs)

  security_group_id = aws_security_group.valkey.id
  cidr_ipv4         = each.value
  description       = "Valkey from application subnet ${each.value}."
  from_port         = 6379
  ip_protocol       = "tcp"
  to_port           = 6379
}