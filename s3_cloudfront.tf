

# unique suffix for bucket
resource "random_id" "bucket_id" {
  byte_length = 4
}

# Private S3 bucket (no ACLs used)
resource "aws_s3_bucket" "static" {
  bucket = "${var.project_name}-static-${random_id.bucket_id.hex}"

  # Using block-level enforcement of public access rather than object ACLs
  # in order to avoid ACL-related deprecation and to keep the bucket private.
  # User should not set website{} block if served via CloudFront (not required).
  tags = {
    Name = "${var.project_name}-static"
  }
}

# Block public access at bucket level
resource "aws_s3_bucket_public_access_block" "static_block" {
  bucket = aws_s3_bucket.static.id

  block_public_acls       = true
  block_public_policy     = true
  ignore_public_acls      = true
  restrict_public_buckets = true
}

# Simple index.html file stored in S3 as an object (private)
resource "aws_s3_bucket_object" "index" {
  bucket       = aws_s3_bucket.static.id
  key          = "index.html"
  content      = "<html><body><h1>Hello from GlobalWebArch (CloudFront + S3)</h1></body></html>"
  content_type = "text/html"
  # omit deprecated object ACL usage; bucket is private and CloudFront OAC + bucket policy grant access
}

# CloudFront Origin Access Control (newer alternative to OAI)
resource "aws_cloudfront_origin_access_control" "oac" {
  name                             = "${var.project_name}-oac"
  description                      = "OAC for CloudFront -> S3"
  origin_access_control_origin_type = "s3"      # required
  signing_protocol                 = "sigv4"   # required
  signing_behavior                 = "always"  # required
}

# S3 bucket policy: allow CloudFront (via OAC) to GetObject from the bucket
# Note: CloudFront OAC uses a service principal which is not directly exposed as a single canonical ARN like OAI.
# Instead, CloudFront signs requests using SigV4; we create a condition that allows GetObject from CloudFront by
# matching the AWS:SourceArn for the distribution in a more specific implementation. For simplicity we allow
# the CloudFront service principal with a condition on source ARN when we know the distribution. Here we keep
# a conservative policy allowing CloudFront (service) to GetObject when requests are signed. In a production
# setup the user can further scope the policy to the distribution's ARN.
data "aws_iam_policy_document" "s3_allow_cloudfront" {
  statement {
    sid    = "AllowCloudFrontServicePrincipalRead"
    effect = "Allow"

    principals {
      type        = "Service"
      identifiers = ["cloudfront.amazonaws.com"]
    }

    actions = [
      "s3:GetObject"
    ]

    resources = [
      "${aws_s3_bucket.static.arn}/*"
    ]
  }
}

resource "aws_s3_bucket_policy" "static_policy" {
  bucket = aws_s3_bucket.static.id
  policy = data.aws_iam_policy_document.s3_allow_cloudfront.json
}

# CloudFront distribution with S3 origin and OAC
resource "aws_cloudfront_distribution" "cdn" {
  enabled             = true
  is_ipv6_enabled     = true
  default_root_object = "index.html"

  origin {
    domain_name = aws_s3_bucket.static.bucket_regional_domain_name
    origin_id   = "s3-${aws_s3_bucket.static.id}"

    origin_access_control_id = aws_cloudfront_origin_access_control.oac.id
  }

  default_cache_behavior {
    target_origin_id       = "s3-${aws_s3_bucket.static.id}"
    viewer_protocol_policy = "redirect-to-https"
    allowed_methods        = ["GET", "HEAD"]
    cached_methods         = ["GET", "HEAD"]

    # forwarded_values needs cookies block (even if the user does not forward cookies)
    forwarded_values {
      query_string = false
      cookies {
        forward = "none"
      }
    }

    # user should keep minimal caching settings here and extend if needed
  }

  restrictions {
    geo_restriction {
      restriction_type = "none"
    }
  }

  # User should use the default CloudFront certificate for the *.cloudfront.net domain.
  viewer_certificate {
    cloudfront_default_certificate = true
  }

  tags = {
    Name = "${var.project_name}-cdn"
  }
}