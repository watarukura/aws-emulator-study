data "terraform_remote_state" "compute" {
  backend = "s3"

  config = {
    bucket = "000000000000-tfstate"
    key    = "dev/compute.tfstate"
    region = "ap-northeast-1"
  }
}
