

variable "region" {
  type        = string
  description = "AWS region to deploy into"
  default     = "us-east-1"
}

variable "project_name" {
  type        = string
  description = "Name prefix for resources"
  default     = "globalwebarch-demo"
}

variable "vpc_cidr" {
  type    = string
  default = "10.0.0.0/16"
}

variable "public_subnets_cidr" {
  type    = list(string)
  description = "List of public subnets CIDRs (one per AZ)"
  default     = ["10.0.1.0/24", "10.0.2.0/24"]
}

variable "private_subnets_cidr" {
  type    = list(string)
  description = "List of private subnets CIDRs (one per AZ)"
  default     = ["10.0.11.0/24", "10.0.12.0/24"]
}

variable "ami" {
  type        = string
  description = "AMI ID for EC2 web servers (Linux)"
  default     = "ami-09d3b3274b6c5d4aa"  # valid for us-east-1
}

variable "instance_type" {
  type        = string
  description = "EC2 instance type for web servers"
  default     = "t3.micro"
}

variable "key_pair_name" {
  type        = string
  description = "Existing EC2 Key Pair name for SSH (optional)"
  default     = ""
}

variable "min_size" {
  type    = number
  default = 1
}

variable "max_size" {
  type    = number
  default = 3
}

variable "desired_capacity" {
  type    = number
  default = 1
}

variable "domain_name" {
  type        = string
  description = "Optional domain name to register in Route53 or to map CloudFront"
  default     = ""
}

variable "hosted_zone_id" {
  type        = string
  description = "Route53 Hosted Zone ID for domain_name (if using Route53)"
  default     = ""
}