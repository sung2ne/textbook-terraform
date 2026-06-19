
variable "subnet_count" {
  type        = number
  description = "DEPRECATED: v2.0.0에서 제거됩니다. subnet_cidrs 변수를 사용하세요."
  default     = null
}

variable "subnet_cidrs" {
  type        = list(string)
  description = "서브넷 CIDR 목록 (v2.0.0에서 subnet_count를 대체)"
  default     = []
}
