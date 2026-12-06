resource "aws_security_group" "alb" {
  name        = "${var.env}-${var.product}-alb-sg"
  description = "Allow HTTP access to the internal application load balancer from the VPC."
  vpc_id      = var.vpc_id

  tags = {
    Name = "${var.env}-${var.product}-alb-sg"
  }
}

resource "aws_vpc_security_group_ingress_rule" "alb" {
  security_group_id = aws_security_group.alb.id
  cidr_ipv4         = var.vpc_cidr
  description       = "Application traffic from within the VPC."
  from_port         = var.application_port
  ip_protocol       = "tcp"
  to_port           = var.application_port
}

resource "aws_vpc_security_group_egress_rule" "alb" {
  security_group_id = aws_security_group.alb.id
  cidr_ipv4         = var.vpc_cidr
  description       = "Forward application traffic to targets within the VPC."
  from_port         = var.application_port
  ip_protocol       = "tcp"
  to_port           = var.application_port
}

resource "aws_lb" "this" {
  name               = "${var.env}-${var.product}-alb"
  internal           = true
  load_balancer_type = "application"

  drop_invalid_header_fields = true
  security_groups            = [aws_security_group.alb.id]
  subnets                    = var.application_subnet_ids

  tags = {
    Name = "${var.env}-${var.product}-alb"
  }
}

resource "aws_lb_target_group" "application" {
  name        = "${var.env}-${var.product}-app"
  port        = var.application_port
  protocol    = "HTTP"
  target_type = "ip"
  vpc_id      = var.vpc_id

  health_check {
    enabled  = true
    path     = "/"
    matcher  = "200-399"
    protocol = "HTTP"
  }

  tags = {
    Name = "${var.env}-${var.product}-app"
  }
}

# trivy:ignore:AWS-0054 Internal ALB reachable only from the CloudFront VPC origin (http-only); TLS terminates at CloudFront.
resource "aws_lb_listener" "http" {
  load_balancer_arn = aws_lb.this.arn
  port              = var.application_port
  protocol          = "HTTP"

  default_action {
    type             = "forward"
    target_group_arn = aws_lb_target_group.application.arn
  }
}