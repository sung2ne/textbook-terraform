
variable "instance_type" {
  type        = string
  description = "EC2 인스턴스 타입"

  validation {
    condition = contains([
      "t3.micro", "t3.small", "t3.medium",
      "t3.large", "m5.large", "m5.xlarge"
    ], var.instance_type)
    error_message = "승인된 인스턴스 타입 목록에서 선택하세요."
  }
}

variable "ami_id" {
  type        = string
  description = "AMI ID"

  validation {
    condition     = can(regex("^ami-[0-9a-f]{8,17}$", var.ami_id))
    error_message = "유효한 AMI ID 형식이어야 합니다. 예: ami-0c02fb55956c7d316"
  }
}

variable "allowed_ports" {
  type        = list(number)
  description = "보안 그룹에서 허용할 포트 목록"

  validation {
    condition     = alltrue([for p in var.allowed_ports : p >= 1 && p <= 65535])
    error_message = "포트는 1 이상 65535 이하의 정수여야 합니다."
  }
}
