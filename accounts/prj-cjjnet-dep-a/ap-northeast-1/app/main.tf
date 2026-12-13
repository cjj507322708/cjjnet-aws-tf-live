module "sg" {
  source = "git::git@github.com:cjj507322708/cjjnet-aws-terraform-modules.git//resource_sg?ref=v1.1.0"

  security_groups = {
    "dep-a-allow-internal" = {
      description           = "dep-a allow internal traffic"
      vpc_ssm_parameter_arn = "arn:aws:ssm:ap-northeast-1:498646099241:parameter/cjjnet/network/vpc-cjjnet-main/vpc_id"
      ingress_rules = [
        { from_port = 0, to_port = 0, protocol = "-1", cidr_blocks = ["10.0.0.0/8"] }
      ]
      egress_rules = [
        { from_port = 0, to_port = 0, protocol = "-1", cidr_blocks = ["0.0.0.0/0"] }
      ]
    }
  }
}

module "ec2" {
  source = "git::git@github.com:cjj507322708/cjjnet-aws-terraform-modules.git//resource_ec2?ref=v1.1.0"

  instances = {
    "dep-a-vm1" = {
      ami                      = "ami-0d52744d6551d851e"
      instance_type            = "t2.micro"
      subnet_ssm_parameter_arn = "arn:aws:ssm:ap-northeast-1:498646099241:parameter/cjjnet/network/vpc-cjjnet-main/subnets/subnet-dep-a"
      security_group_ids       = [module.sg.security_group_ids["dep-a-allow-internal"]]
      iam_instance_profile     = null
      tags = {
        Tier = "internal"
      }
    }
  }
}
