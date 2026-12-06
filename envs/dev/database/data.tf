data "aws_vpc" "dev" {
  filter {
    name   = "tag:Name"
    values = ["dev-emu-vpc"]
  }
}

data "aws_subnet" "private_app_1a" {
  filter {
    name   = "vpc-id"
    values = [data.aws_vpc.dev.id]
  }

  filter {
    name   = "cidr-block"
    values = ["10.0.3.0/24"]
  }
}

data "aws_subnet" "private_app_1c" {
  filter {
    name   = "vpc-id"
    values = [data.aws_vpc.dev.id]
  }

  filter {
    name   = "cidr-block"
    values = ["10.0.4.0/24"]
  }
}

data "aws_subnet" "private_db_1a" {
  filter {
    name   = "vpc-id"
    values = [data.aws_vpc.dev.id]
  }

  filter {
    name   = "cidr-block"
    values = ["10.0.5.0/24"]
  }
}

data "aws_subnet" "private_db_1c" {
  filter {
    name   = "vpc-id"
    values = [data.aws_vpc.dev.id]
  }

  filter {
    name   = "cidr-block"
    values = ["10.0.6.0/24"]
  }
}