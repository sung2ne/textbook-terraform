
output "db_password" {
  value     = aws_db_instance.main.password
  sensitive = true  # 없으면 terraform output에서 평문 출력
}

output "db_endpoint" {
  value = aws_db_instance.main.address
  # sensitive 불필요 (민감정보 아님)
}
