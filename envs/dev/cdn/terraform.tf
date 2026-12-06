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
    key          = "dev/cdn.tfstate"
    region       = "ap-northeast-1"
    use_lockfile = true
  }
}

provider "aws" {
  region = "ap-northeast-1"

  # aws-emulator only
  skip_credentials_validation = true
  skip_requesting_account_id  = true
  s3_use_path_style           = true

  default_tags {
    tags = {
      Env              = "dev"
      TerraformManaged = "true"
    }
  }
}

provider "aws" {
  alias  = "virginia"
  region = "us-east-1"

  # aws-emulator only
  skip_credentials_validation = true
  skip_requesting_account_id  = true
  s3_use_path_style           = true

  default_tags {
    tags = {
      Env              = "dev"
      TerraformManaged = "true"
    }
  }
}