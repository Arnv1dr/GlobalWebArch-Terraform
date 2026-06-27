region = "us-east-1"
project_name = "globalwebarch-demo"

# VPC/subnet CIDR per AZ (example for two AZs)
vpc_cidr = "10.0.0.0/16"
public_subnets_cidr = ["10.0.1.0/24", "10.0.2.0/24"]
private_subnets_cidr = ["10.0.11.0/24", "10.0.12.0/24"]

# User should choose an appropriate Linux AMI for users region (example placeholder)
ami = "ami-0c02fb55956c7d316" # user should replace with a region-appropriate Amazon Linux 2 AMI
instance_type = "t3.micro"

# optional
key_pair_name = "" # or "user-key-name"

# autoscaling
min_size = 1
max_size = 3
desired_capacity = 1

# domain (optional)
domain_name = ""  # e.g. "example.com"
hosted_zone_id = "" # Route53 zone id if using Route53