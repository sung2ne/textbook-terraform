
variable "env" {
  type        = string
  description = "배포 환경"

  validation {
    condition     = contains(["dev", "stg", "prod"], var.env)
    error_message = "env는 dev, stg, prod 중 하나여야 합니다."
  }
}

variable "vpc_cidr" {
  type        = string
  description = "VPC CIDR 블록"

  validation {
    condition     = can(cidrhost(var.vpc_cidr, 0))
    error_message = "유효한 CIDR 블록을 입력하세요. 예: 10.0.0.0/16"
  }
}

variable "instance_count" {
  type        = number
  description = "생성할 EC2 인스턴스 수"
  default     = 1

  validation {
    condition     = var.instance_count >= 1 && var.instance_count <= 10
    error_message = "instance_count는 1 이상 10 이하여야 합니다."
  }
}
