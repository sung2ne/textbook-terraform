# compute 레이어에서 SSM을 통해 VPC ID 참조

data "aws_ssm_parameter" "vpc_id" {
  name = "/prod/network/vpc_id"
}

data "aws_ssm_parameter" "private_subnet_ids" {
  name = "/prod/network/private_subnet_ids"
}

locals {
  private_subnet_ids = split(",", data.aws_ssm_parameter.private_subnet_ids.value)
}
