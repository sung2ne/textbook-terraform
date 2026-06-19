# (stg/main.tf, prod/main.tf도 동일한 구조)

locals {
  env = "dev"
}

module "vpc" {
  source = "../../modules/vpc"

  env                 = local.env
  vpc_cidr            = var.vpc_cidr
  public_subnet_cidrs = var.public_subnet_cidrs
  availability_zones  = var.availability_zones
}

module "rds" {
  source = "../../modules/rds"

  env            = local.env
  vpc_id         = module.vpc.vpc_id
  subnet_ids     = module.vpc.private_subnet_ids
  instance_class = var.db_instance_class
  storage_gb     = var.db_storage_gb
  multi_az       = var.db_multi_az
}
