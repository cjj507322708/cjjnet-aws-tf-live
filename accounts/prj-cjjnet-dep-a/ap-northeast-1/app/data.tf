data "aws_ssm_parameter" "vpc_id" {
  name = "arn:aws:ssm:ap-northeast-1:498646099241:parameter/cjjnet/network/vpc-cjjnet-main/vpc_id"
}

data "aws_ssm_parameter" "subnet_dep_a" {
  name = "arn:aws:ssm:ap-northeast-1:498646099241:parameter/cjjnet/network/vpc-cjjnet-main/subnets/subnet-dep-a"
}
