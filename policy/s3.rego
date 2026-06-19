
package main

# ACL이 public-read인 S3 버킷 차단
deny[msg] {
  resource := input.resource_changes[_]
  resource.type == "aws_s3_bucket_acl"
  resource.change.after.acl == "public-read"
  msg := sprintf(
    "S3 버킷 '%v'의 ACL은 public이 될 수 없습니다.",
    [resource.address]
  )
}

# public-read-write는 더 위험
deny[msg] {
  resource := input.resource_changes[_]
  resource.type == "aws_s3_bucket_acl"
  resource.change.after.acl == "public-read-write"
  msg := sprintf(
    "S3 버킷 '%v'의 ACL은 public-read-write가 될 수 없습니다.",
    [resource.address]
  )
}
