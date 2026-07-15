#!/bin/bash
set -euo pipefail

# Amazon Linux 2023 uses dnf. The instance is in a public subnet so it can
# download packages without a paid NAT Gateway. Inbound traffic remains
# restricted to the ALB by the EC2 security group.
dnf install -y httpd
systemctl enable --now httpd

TOKEN=$(curl -fsS -X PUT \
  -H "X-aws-ec2-metadata-token-ttl-seconds: 21600" \
  http://169.254.169.254/latest/api/token)

AZ=$(curl -fsS \
  -H "X-aws-ec2-metadata-token: ${TOKEN}" \
  http://169.254.169.254/latest/meta-data/placement/availability-zone)

INSTANCE_ID=$(curl -fsS \
  -H "X-aws-ec2-metadata-token: ${TOKEN}" \
  http://169.254.169.254/latest/meta-data/instance-id)

mkdir -p /var/www/html/backend

cat > /var/www/html/index.html <<HTML
<!doctype html>
<html lang="en">
  <head><meta charset="utf-8"><title>GlobalWebArch Backend</title></head>
  <body>
    <h1>GlobalWebArch EC2 backend</h1>
    <p>Instance: ${INSTANCE_ID}</p>
    <p>Availability Zone: ${AZ}</p>
  </body>
</html>
HTML

cp /var/www/html/index.html /var/www/html/backend/index.html
printf 'healthy\n' > /var/www/html/health
