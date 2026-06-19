
data "vault_kv_secret_v2" "rds" {
  mount = "secret"
  name  = "prod/rds"
}

resource "aws_db_instance" "main" {
  password = data.vault_kv_secret_v2.rds.data["password"]
}
