locals {
  instances = {
    "dep-a-vm1" = {
      ami                  = "ami-0d52744d6551d851e"
      instance_type        = "t3.micro"
      iam_instance_profile = null
      tags = {
        Tier = "internal"
      }
    }
  }
}

module "sg_allow_internal" {
  source = "git::git@github.com:cjj507322708/cjjnet-aws-terraform-modules.git//sg?ref=v2.0.0"

  name        = "dep-a-allow-internal"
  description = "dep-a allow internal traffic"
  vpc_id      = data.aws_ssm_parameter.vpc_id.value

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

module "ec2" {
  for_each = local.instances
  source   = "git::git@github.com:cjj507322708/cjjnet-aws-terraform-modules.git//ec2?ref=v2.0.0"

  name                   = each.key
  ami                    = each.value.ami
  instance_type          = each.value.instance_type
  subnet_id              = data.aws_ssm_parameter.subnet_dep_a.value
  vpc_security_group_ids = [module.sg_allow_internal.security_group_id]
  iam_instance_profile   = each.value.iam_instance_profile
  tags                   = each.value.tags
}
