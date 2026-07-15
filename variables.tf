variable "region" {
  type        = string
  description = "AWS region in which the regional resources are created."
}

variable "project_name" {
  type        = string
  description = "Short lowercase name used as a prefix for AWS resources."

  validation {
    condition     = can(regex("^[a-z0-9-]{3,20}$", var.project_name))
    error_message = "project_name must contain 3-20 lowercase letters, numbers, or hyphens."
  }
}

variable "vpc_cidr" {
  type        = string
  description = "CIDR block for the project VPC."
}

variable "public_subnets_cidr" {
  type        = list(string)
  description = "CIDR blocks for at least two public subnets in separate Availability Zones."

  validation {
    condition     = length(var.public_subnets_cidr) >= 2
    error_message = "At least two public subnet CIDR blocks are required for high availability."
  }
}

variable "instance_type" {
  type        = string
  description = "EC2 instance type used by the Auto Scaling Group."
}

variable "min_size" {
  type        = number
  description = "Minimum number of EC2 instances maintained by the Auto Scaling Group."

  validation {
    condition     = var.min_size >= 2
    error_message = "min_size must be at least 2 to maintain backend capacity across two Availability Zones."
  }
}

variable "desired_capacity" {
  type        = number
  description = "Initial number of EC2 instances created by the Auto Scaling Group."
}

variable "max_size" {
  type        = number
  description = "Maximum number of EC2 instances allowed in the Auto Scaling Group."
}
