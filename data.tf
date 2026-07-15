# Select available Availability Zones in the configured region.
data "aws_availability_zones" "available" {
  state = "available"
}

# AWS-maintained public parameter that resolves to the latest Amazon Linux 2023 AMI.
data "aws_ssm_parameter" "al2023_ami" {
  name = "/aws/service/ami-amazon-linux-latest/al2023-ami-kernel-default-x86_64"
}

# AWS-maintained IP ranges used by CloudFront when connecting to origins.
data "aws_ec2_managed_prefix_list" "cloudfront_origin" {
  name = "com.amazonaws.global.cloudfront.origin-facing"
}
