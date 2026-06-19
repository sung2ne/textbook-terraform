
module "vpc" {
  source = "./modules/vpc"

  env                 = var.env
  vpc_cidr            = "10.0.0.0/16"
  public_subnet_cidrs = ["10.0.1.0/24", "10.0.2.0/24"]
  availability_zones  = ["ap-northeast-2a", "ap-northeast-2c"]
}

# 모듈 출력값 참조
resource "aws_instance" "web" {
  subnet_id = module.vpc.public_subnet_ids[0]
  # ...
}
