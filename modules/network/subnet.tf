resource "aws_subnet" "public_1a" {
  vpc_id            = aws_vpc.this.id
  cidr_block        = var.public_subnet_1a_cidr
  availability_zone = "ap-northeast-1a"

  tags = {
    Name = "${var.env}-${var.product}-subnet-public-1a"
  }
}

resource "aws_subnet" "public_1c" {
  vpc_id            = aws_vpc.this.id
  cidr_block        = var.public_subnet_1c_cidr
  availability_zone = "ap-northeast-1c"

  tags = {
    Name = "${var.env}-${var.product}-subnet-public-1c"
  }
}

resource "aws_subnet" "private_app_1a" {
  vpc_id            = aws_vpc.this.id
  cidr_block        = var.private_app_subnet_1a_cidr
  availability_zone = "ap-northeast-1a"

  tags = {
    Name = "${var.env}-${var.product}-subnet-private-1a"
  }
}

resource "aws_subnet" "private_app_1c" {
  vpc_id            = aws_vpc.this.id
  cidr_block        = var.private_app_subnet_1c_cidr
  availability_zone = "ap-northeast-1c"

  tags = {
    Name = "${var.env}-${var.product}-subnet-private-1c"
  }
}

resource "aws_subnet" "private_db_1a" {
  vpc_id            = aws_vpc.this.id
  cidr_block        = var.private_db_subnet_1a_cidr
  availability_zone = "ap-northeast-1a"

  tags = {
    Name = "${var.env}-${var.product}-subnet-private-1a"
  }
}

resource "aws_subnet" "private_db_1c" {
  vpc_id            = aws_vpc.this.id
  cidr_block        = var.private_db_subnet_1c_cidr
  availability_zone = "ap-northeast-1c"

  tags = {
    Name = "${var.env}-${var.product}-subnet-private-1c"
  }
}
