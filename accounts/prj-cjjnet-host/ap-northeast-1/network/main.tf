module "vpc" {
  source = "git::git@github.com:cjj507322708/cjjnet-aws-terraform-modules.git//resource_vpc?ref=v1.1.0"

  vpcs = var.vpcs
}

module "sg" {
  source = "git::git@github.com:cjj507322708/cjjnet-aws-terraform-modules.git//resource_sg?ref=v1.1.0"

  security_groups = {
    "allow-internal" = {
      description = "allow internal traffic"
      vpc_id      = module.vpc.vpc_ids["vpc-cjjnet-main"]
      ingress_rules = [
        { from_port = 0, to_port = 0, protocol = "-1", cidr_blocks = ["10.0.0.0/8"] }
      ]
      egress_rules = [
        { from_port = 0, to_port = 0, protocol = "-1", cidr_blocks = ["0.0.0.0/0"] }
      ]
    }
  }
}

module "ram" {
  source = "git::git@github.com:cjj507322708/cjjnet-aws-terraform-modules.git//resource_ram?ref=v1.1.0"

  shares = {
    "ram-share-to-940827433642" = {
      principals = ["940827433642"]
      resource_arns = {
        "subnet-dep-a"     = module.vpc.subnet_arns["vpc-cjjnet-main-subnet-dep-a"]
        "ssm-vpc-main"     = module.vpc.vpc_ssm_parameter_arns["vpc-cjjnet-main"]
        "ssm-subnet-dep-a" = module.vpc.subnet_ssm_parameter_arns["vpc-cjjnet-main-subnet-dep-a"]
      }
    }
  }
}
