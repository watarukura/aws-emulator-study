resource "aws_nat_gateway" "nat_1a" {
  allocation_id = aws_eip.nat_1a.id
  subnet_id     = aws_subnet.public_1a.id

  tags = {
    Name = "${var.env}-${var.product}-nat-gateway-1c"
  }

  depends_on = [aws_internet_gateway.this]
}
resource "aws_nat_gateway" "nat_1c" {
  allocation_id = aws_eip.nat_1c.id
  subnet_id     = aws_subnet.public_1c.id

  tags = {
    Name = "${var.env}-${var.product}-nat-gateway-1c"
  }

  depends_on = [aws_internet_gateway.this]
}

resource "aws_eip" "nat_1a" {
  domain = "vpc"

  tags = {
    Name = "${var.env}-${var.product}-nat-gateway-eip-1a"
  }
}
resource "aws_eip" "nat_1c" {
  domain = "vpc"

  tags = {
    Name = "${var.env}-${var.product}-nat-gateway-eip-1c"
  }
}

