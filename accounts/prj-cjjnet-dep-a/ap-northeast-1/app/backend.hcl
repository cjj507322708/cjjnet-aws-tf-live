bucket         = "cjjnet-tfstate-prj-cjjnet-dep-a-940827433642"
key            = "accounts/prj-cjjnet-dep-a/ap-northeast-1/app/terraform.tfstate"
region         = "ap-northeast-1"
encrypt        = true
dynamodb_table = "cjjnet-tflock"
assume_role = {
  role_arn = "arn:aws:iam::940827433642:role/role-terraform-dep-a"
}
