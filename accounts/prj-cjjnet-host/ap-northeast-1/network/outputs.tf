output "vpc_id" {
  value = module.vpc.vpc_id
}

output "subnet_arns" {
  value = module.vpc.subnet_arns
}

output "vpc_ssm_parameter_arn" {
  value = module.vpc.vpc_ssm_parameter_arn
}

output "subnet_ssm_parameter_arns" {
  value = module.vpc.subnet_ssm_parameter_arns
}

output "security_group_id" {
  value = module.sg_allow_internal.security_group_id
}
