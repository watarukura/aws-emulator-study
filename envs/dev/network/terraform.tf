terraform {
  required_version = "1.17.2"

  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "6.71.0"
    }
  }

  backend "s3" {
    bucket       = "000000000000-tfstate"
    key          = "dev/network.tfstate"
    region       = "ap-northeast-1"
    use_lockfile = true
  }
}

provider "aws" {
  region = "ap-northeast-1"

  #default_tags {
  #  tags = {
  #    Env              = "stg"
  #    TerraformManaged = "true"
  #  }
  #}
}
