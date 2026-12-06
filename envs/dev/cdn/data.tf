data "aws_route53_zone" "application" {
  name = local.application_domain_name
}

data "terraform_remote_state" "compute" {
  backend = "s3"

  config = {
    bucket = "000000000000-tfstate"
    key    = "dev/compute.tfstate"
    region = "ap-northeast-1"
  }
}
