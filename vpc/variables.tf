
variable "project" {
  type        = string
  description = "프로젝트 코드 (예: order, payment)"
}

variable "env" {
  type        = string
  description = "배포 환경"
  validation {
    condition     = contains(["dev", "stg", "prod"], var.env)
    error_message = "env는 dev, stg, prod 중 하나여야 합니다."
  }
}

variable "cost_center" {
  type        = string
  description = "비용 센터 코드"
}

variable "owner" {
  type        = string
  description = "리소스 담당자 이메일"
}

variable "extra_tags" {
  type        = map(string)
  description = "추가 태그"
  default     = {}
}
