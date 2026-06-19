
variable "env" {
  type        = string
  description = "배포 환경 (dev, stg, prod)"
}

variable "vpc_cidr" {
  type        = string
  description = "VPC CIDR 블록"
  default     = "10.0.0.0/16"
}

variable "public_subnet_cidrs" {
  type        = list(string)
  description = "퍼블릭 서브넷 CIDR 목록"
  default     = ["10.0.1.0/24", "10.0.2.0/24"]
}

variable "availability_zones" {
  type        = list(string)
  description = "서브넷을 배치할 가용 영역 목록"
  default     = ["ap-northeast-2a", "ap-northeast-2c"]
}
