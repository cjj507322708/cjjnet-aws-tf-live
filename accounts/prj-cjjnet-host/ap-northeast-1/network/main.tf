module "vpc" {
  source = "git::git@github.com:cjj507322708/cjjnet-aws-terraform-modules.git//vpc?ref=v2.0.0"

  name = "vpc-cjjnet-main"
  cidr = "10.0.0.0/16"

  public_subnets = {
    "subnet-public" = {
      cidr = "10.0.0.0/24"
      az   = "ap-northeast-1a"
    }
  }

  private_subnets = {
    "subnet-dep-a" = {
      cidr = "10.0.1.0/24"
      az   = "ap-northeast-1a"
    }
  }

  nat_gateways = {
    "nat-cjjnet-ap-northeast-1" = {
      subnet_name = "subnet-public"
    }
  }

  enable_s3_endpoint    = true
  publish_to_ssm        = true
  ssm_prefix            = "/cjjnet/network"
  ssm_published_subnets = ["subnet-dep-a"]
}

module "sg_allow_internal" {
  source = "git::git@github.com:cjj507322708/cjjnet-aws-terraform-modules.git//sg?ref=v2.0.0"

  name        = "allow-internal"
  description = "Allow RFC1918 internal traffic"
  vpc_id      = module.vpc.vpc_id

  ingress_rules = {
    allow_rfc1918 = {
      description = "Allow all traffic from 10.0.0.0/8"
      ip_protocol = "-1"
      cidr_ipv4   = "10.0.0.0/8"
    }
  }

  egress_rules = {
    allow_all = {
      description = "Allow all outbound IPv4 traffic"
      ip_protocol = "-1"
      cidr_ipv4   = "0.0.0.0/0"
    }
  }
}

module "ram_dep_a" {
  source = "git::git@github.com:cjj507322708/cjjnet-aws-terraform-modules.git//ram?ref=v2.0.0"

  name       = "ram-share-to-940827433642"
  principals = ["940827433642"]

  resource_arns = {
    "subnet-dep-a"     = module.vpc.subnet_arns["subnet-dep-a"]
    "ssm-vpc-main"     = module.vpc.vpc_ssm_parameter_arn
    "ssm-subnet-dep-a" = module.vpc.subnet_ssm_parameter_arns["subnet-dep-a"]
  }
}
