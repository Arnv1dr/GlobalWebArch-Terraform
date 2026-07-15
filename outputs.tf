output "cloudfront_url" {
  description = "Primary HTTPS URL for the website."
  value       = "https://${aws_cloudfront_distribution.cdn.domain_name}"
}

output "static_page_url" {
  description = "Static S3 content delivered through CloudFront."
  value       = "https://${aws_cloudfront_distribution.cdn.domain_name}/"
}

output "backend_page_url" {
  description = "Autoscaling EC2 backend delivered through CloudFront and the ALB."
  value       = "https://${aws_cloudfront_distribution.cdn.domain_name}/backend/index.html"
}


output "alb_dns_name" {
  description = "ALB DNS name for troubleshooting. Direct access is limited to CloudFront IP ranges."
  value       = aws_lb.alb.dns_name
}

output "autoscaling_group_name" {
  description = "Name of the EC2 Auto Scaling Group."
  value       = aws_autoscaling_group.web.name
}

output "s3_bucket_name" {
  description = "Name of the private static-content bucket."
  value       = aws_s3_bucket.static.bucket
}

output "vpc_id" {
  description = "ID of the project VPC."
  value       = aws_vpc.this.id
}
