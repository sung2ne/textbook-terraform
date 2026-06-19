
package main

# 프로덕션 환경에서 허용된 인스턴스 타입
allowed_instance_types := {
  "t3.small", "t3.medium", "t3.large",
  "m5.large", "m5.xlarge", "m5.2xlarge",
  "c5.large", "c5.xlarge"
}

deny[msg] {
  resource := input.resource_changes[_]
  resource.type == "aws_instance"
  resource.change.after != null

  instance_type := resource.change.after.instance_type
  not allowed_instance_types[instance_type]

  msg := sprintf(
    "인스턴스 타입 '%v'은 허용되지 않습니다. 허용: %v",
    [instance_type, allowed_instance_types]
  )
}
