output "alb_dns_name" {
  description = "ALB DNS name"
  value       = aws_lb.alb.dns_name
}

output "cloudfront_domain" {
  description = "CloudFront domain"
  value       = aws_cloudfront_distribution.cdn.domain_name
}

output "s3_bucket_name" {
  description = "S3 static bucket name"
  value       = aws_s3_bucket.static.id
}

output "vpc_id" {
  description = "VPC id"
  value       = aws_vpc.this.id
}