# Optional single instance for testing (not used by ASG)
resource "aws_instance" "example" {
  count         = 0
  ami           = var.ami
  instance_type = var.instance_type
  subnet_id     = aws_subnet.public[0].id
  vpc_security_group_ids = [aws_security_group.web_sg.id]
  key_name      = var.key_pair_name != "" ? var.key_pair_name : null

  user_data = file("${path.module}/user-data-az.sh")

  tags = { Name = "${var.project_name}-single-test" }
}
