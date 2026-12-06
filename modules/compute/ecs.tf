resource "aws_ecs_cluster" "this" {
  name = "${var.env}-${var.product}"

  tags = {
    Name = "${var.env}-${var.product}"
  }
}