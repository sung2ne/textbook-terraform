
# 전용 KMS 키 생성
resource "aws_kms_key" "terraform_state" {
  description             = "Terraform state 암호화 키"
  deletion_window_in_days = 30
  enable_key_rotation     = true  # 1년마다 자동 키 로테이션

  policy = jsonencode({
    Version = "2012-10-17"
    Statement = [
      {
        Sid    = "Enable IAM User Permissions"
        Effect = "Allow"
        Principal = {
          AWS = "arn:aws:iam::${data.aws_caller_identity.current.account_id}:root"
        }
        Action   = "kms:*"
        Resource = "*"
      },
      {
        Sid    = "Allow Terraform Roles"
        Effect = "Allow"
        Principal = {
          AWS = [
            aws_iam_role.terraform_dev.arn,
            aws_iam_role.terraform_prod.arn,
          ]
        }
        Action = [
          "kms:GenerateDataKey",
          "kms:Decrypt",
        ]
        Resource = "*"
      }
    ]
  })
}

# S3 KMS 암호화 설정
resource "aws_s3_bucket_server_side_encryption_configuration" "state" {
  bucket = aws_s3_bucket.terraform_state.id

  rule {
    apply_server_side_encryption_by_default {
      sse_algorithm     = "aws:kms"
      kms_master_key_id = aws_kms_key.terraform_state.arn
    }
    bucket_key_enabled = true  # KMS API 호출 횟수 줄여 비용 절감
  }
}
