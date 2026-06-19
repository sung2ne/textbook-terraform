
terraform {
  cloud {
    organization = "my-company"

    workspaces {
      name = "production-vpc"
    }
  }
}
