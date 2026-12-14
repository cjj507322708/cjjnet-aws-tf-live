bucket              = "cjjnet-tfstate-prj-cjjnet-host-498646099241"
key                 = "accounts/prj-cjjnet-host/ap-northeast-1/network/terraform.tfstate"
region              = "ap-northeast-1"
encrypt             = true
use_lockfile        = true
allowed_account_ids = ["498646099241"]
assume_role = {
  role_arn     = "arn:aws:iam::498646099241:role/role-terraform-host"
  session_name = "tf-backend-host-network"
}
