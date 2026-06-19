
variable "db_config" {
  type = object({
    engine         = string
    engine_version = string
    instance_class = string
    storage_gb     = number
    multi_az       = bool
    username       = string
  })
  description = "RDS 인스턴스 설정"

  validation {
    condition     = contains(["mysql", "postgres"], var.db_config.engine)
    error_message = "engine은 mysql 또는 postgres여야 합니다."
  }

  validation {
    condition     = var.db_config.storage_gb >= 20
    error_message = "스토리지는 최소 20GB 이상이어야 합니다."
  }
}
