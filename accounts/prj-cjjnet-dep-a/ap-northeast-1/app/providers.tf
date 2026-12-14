provider "aws" {
  region              = "ap-northeast-1"
  allowed_account_ids = ["940827433642"]

  assume_role {
    role_arn     = "arn:aws:iam::940827433642:role/role-terraform-dep-a"
    session_name = "tf-provider-dep-a-app"
  }

  default_tags {
    tags = {
      ManagedBy = "Terraform"
      Account   = "prj-cjjnet-dep-a"
    }
  }
}
