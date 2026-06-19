
vpc_cidr            = "10.30.0.0/16"
public_subnet_cidrs = ["10.30.1.0/24", "10.30.2.0/24", "10.30.3.0/24"]
availability_zones  = ["ap-northeast-2a", "ap-northeast-2c", "ap-northeast-2d"]

db_instance_class = "db.r6g.large"
db_storage_gb     = 200
db_multi_az       = true
