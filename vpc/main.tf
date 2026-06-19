
module "vpc" {
  source  = "terraform-aws-modules/vpc/aws"
  version = "~> 5.0"

  name = "${var.project}-${var.env}-vpc"
  cidr = var.cidr

  azs             = var.availability_zones
  private_subnets = var.private_subnets
  public_subnets  = var.public_subnets

  enable_nat_gateway   = true
  single_nat_gateway   = var.env != "prod"
  enable_dns_hostnames = true

  # 사내 필수 태그 자동 적용
  tags = merge(var.extra_tags, {
    Project     = var.project
    Environment = var.env
    CostCenter  = var.cost_center
    Owner       = var.owner
    ManagedBy   = "terraform"
    ModuleVersion = "v1.2.0"
  })
}
