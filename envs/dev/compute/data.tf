data "terraform_remote_state" "network" {
  backend = "s3"

  config = {
    bucket = "000000000000-tfstate"
    key    = "dev/network.tfstate"
    region = "ap-northeast-1"
  }
}