data "aws_ami" "amazon_linux_2" {
  most_recent = true
  owners      = ["amazon"]
  filter {
    name   = "name"
    values = ["amzn2-ami-hvm-*-x86_64-gp2"]
  }
}
# Example: get a public IP (for SSH security group restriction)
data "http" "my_ip" {
  url = "https://checkip.amazonaws.com/"
}