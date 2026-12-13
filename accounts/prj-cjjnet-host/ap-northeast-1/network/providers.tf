provider "aws" {
  region = "ap-northeast-1"

  assume_role {
    role_arn = "arn:aws:iam::498646099241:role/role-terraform-host"
  }

  default_tags {
    tags = {
      ManagedBy = "Terraform"
      Account   = "prj-cjjnet-host"
    }
  }
}
