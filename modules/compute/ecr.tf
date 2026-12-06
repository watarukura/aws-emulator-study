resource "aws_ecr_repository" "application" {
  name                 = "${var.env}-${var.product}"
  image_tag_mutability = "IMMUTABLE"

  image_scanning_configuration {
    scan_on_push = true
  }

  encryption_configuration {
    encryption_type = "AES256"
  }

  tags = {
    Name = "${var.env}-${var.product}"
  }
}