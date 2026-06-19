
terraform {
  backend "s3" {
    bucket  = "my-terraform-state"
    key     = "production/terraform.tfstate"
    region  = "ap-northeast-2"
  }

  encryption {
    key_provider "aws_kms" "main" {
      kms_key_id = "arn:aws:kms:ap-northeast-2:123456789012:key/mrk-xxx"
    }

    method "aes_gcm" "default" {
      keys = key_provider.aws_kms.main
    }

    state {
      method = method.aes_gcm.default
    }

    plan {
      method = method.aes_gcm.default
    }
  }
}
