data "aws_availability_zones" "available" {
  state = "available"
}

module "vpc" {
  source = "terraform-aws-modules/vpc/aws"

  name = "my-vpc"
  cidr = local.config.vpc.cidr
  
  azs             = slice(data.aws_availability_zones.available.names, 0, length(local.config.vpc.private_subnets))
  private_subnets = local.config.vpc.private_subnets
  public_subnets  = local.config.vpc.public_subnets

  enable_nat_gateway = true
  enable_vpn_gateway = true

  tags = {
    managed_by  = "terraform"
    Environment = local.config.env
  }
}
