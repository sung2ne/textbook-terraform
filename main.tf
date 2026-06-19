
locals {
  # 이전 변수(subnet_count)와 새 변수(subnet_cidrs) 동시 지원
  effective_subnet_cidrs = length(var.subnet_cidrs) > 0 ? var.subnet_cidrs : (
    var.subnet_count != null ?
    [for i in range(var.subnet_count) : cidrsubnet(var.vpc_cidr, 8, i)] :
    []
  )
}
