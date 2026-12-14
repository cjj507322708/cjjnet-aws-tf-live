provider "aws" {
  region              = "ap-northeast-1"
  allowed_account_ids = ["498646099241"]

  assume_role {
    role_arn     = "arn:aws:iam::498646099241:role/role-terraform-host"
    session_name = "tf-provider-host-network"
  }

  default_tags {
    tags = {
      ManagedBy = "Terraform"
      Account   = "prj-cjjnet-host"
    }
  }
}
