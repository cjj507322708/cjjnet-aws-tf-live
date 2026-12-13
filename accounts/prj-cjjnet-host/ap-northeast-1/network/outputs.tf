output "vpc_ids" {
  value = module.vpc.vpc_ids
}

output "subnet_arns" {
  value = module.vpc.subnet_arns
}

output "vpc_ssm_parameter_arns" {
  value = module.vpc.vpc_ssm_parameter_arns
}

output "subnet_ssm_parameter_arns" {
  value = module.vpc.subnet_ssm_parameter_arns
}
