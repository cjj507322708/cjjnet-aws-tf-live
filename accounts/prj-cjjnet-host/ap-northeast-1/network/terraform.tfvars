vpcs = {
  "vpc-cjjnet-main" = {
    cidr = "10.0.0.0/16"
    public_subnets = [
      { name = "subnet-public", cidr = "10.0.0.0/24", az = "ap-northeast-1a" }
    ]
    private_subnets = [
      { name = "subnet-dep-a", cidr = "10.0.1.0/24", az = "ap-northeast-1a" }
    ]
    nat_gateways = [
      { name = "nat-cjjnet-ap-northeast-1", subnet_name = "subnet-public" }
    ]
  }
}
