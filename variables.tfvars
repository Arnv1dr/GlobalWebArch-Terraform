region       = "us-east-1"
project_name = "globalwebarch"

vpc_cidr            = "10.0.0.0/16"
public_subnets_cidr = ["10.0.1.0/24", "10.0.2.0/24"]

instance_type    = "t3.micro"
min_size         = 2
desired_capacity = 2
max_size         = 4
