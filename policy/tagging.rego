
package main

# 허용된 태그 목록
required_tags := ["Environment", "Team", "CostCenter"]

# EC2 인스턴스에 필수 태그 검사
deny[msg] {
  resource := input.resource_changes[_]
  resource.type == "aws_instance"
  resource.change.after != null    # 삭제 리소스 제외

  tag := required_tags[_]
  not resource.change.after.tags[tag]

  msg := sprintf(
    "EC2 인스턴스 '%v'에 '%v' 태그가 없습니다.",
    [resource.address, tag]
  )
}
