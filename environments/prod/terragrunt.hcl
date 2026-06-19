
include "root" {
  path = find_in_parent_folders()
}

inputs = {
  env           = "prod"
  instance_type = "m5.large"
  multi_az      = true
}
