# GlobalWebArch code corrections

This revision simplifies and aligns the Terraform implementation with the assignment requirements.

## Main corrections

- Removed hardcoded and placeholder AWS credentials.
- Removed duplicate standalone EC2 resources; the Auto Scaling Group is the only EC2 owner.
- Changed the prototype to two public subnets to avoid the cost of a NAT Gateway while retaining ALB-only inbound access to EC2.
- Set minimum and desired ASG capacity to two for multi-AZ availability.
- Replaced the deprecated `aws_s3_bucket_object` resource with `aws_s3_object`.
- Restricted S3 access to the specific CloudFront distribution ARN.
- Restricted ALB ingress to the AWS-managed CloudFront origin-facing prefix list.
- Removed SSH access and replaced broad S3 permissions with an SSM-only EC2 role.
- Required IMDSv2 and updated user data for Amazon Linux 2023.
- Added the ALB as a second CloudFront origin for `/backend/*`, matching the conception-phase request flow.
- Removed Route 53 from the deployable prototype. The CloudFront domain is used to reduce cost and avoid an incomplete custom-domain/TLS setup.

## Credential-free checks

A user without AWS credentials can run:

```powershell
terraform init
terraform fmt -check
terraform validate
```

A real `terraform plan` or `terraform apply` contacts AWS and therefore requires valid AWS credentials. It can also create billable resources.
