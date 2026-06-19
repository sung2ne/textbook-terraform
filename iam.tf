# dev 환경 Terraform 역할 — dev state만 접근 가능

resource "aws_iam_role_policy" "terraform_dev" {
  name = "terraform-dev-state-policy"
  role = aws_iam_role.terraform_dev.id

  policy = jsonencode({
    Version = "2012-10-17"
    Statement = [
      {
        Effect = "Allow"
        Action = [
          "s3:GetObject",
          "s3:PutObject",
          "s3:DeleteObject",
          "s3:ListBucket",
        ]
        Resource = [
          "arn:aws:s3:::company-terraform-state",
          "arn:aws:s3:::company-terraform-state/dev/*",  # dev만 접근 가능
        ]
      },
      {
        Effect = "Allow"
        Action = [
          "dynamodb:GetItem",
          "dynamodb:PutItem",
          "dynamodb:DeleteItem",
        ]
        Resource = "arn:aws:dynamodb:ap-northeast-2:123456789012:table/terraform-state-lock"
      },
      {
        Effect = "Allow"
        Action = [
          "kms:GenerateDataKey",
          "kms:Decrypt",
        ]
        Resource = aws_kms_key.terraform_state.arn
      }
    ]
  })
}
