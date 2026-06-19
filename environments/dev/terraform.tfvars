
vpc_cidr            = "10.10.0.0/16"
public_subnet_cidrs = ["10.10.1.0/24", "10.10.2.0/24"]
availability_zones  = ["ap-northeast-2a", "ap-northeast-2c"]

db_instance_class = "db.t3.micro"
db_storage_gb     = 20
db_multi_az       = false
