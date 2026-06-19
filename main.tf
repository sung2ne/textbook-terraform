
locals {
  env = terraform.workspace
}

resource "aws_instance" "web" {
  instance_type = local.env == "prod" ? "m5.large" : "t3.micro"

  tags = {
    Environment = local.env
  }
}
