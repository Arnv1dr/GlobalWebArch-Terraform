terraform {
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 4.16"
    }
  }

}

provider "aws" {
  region  = var.region
  access_key = "insert access key here"
  secret_key = "insert secrety key here"
}



resource "aws_instance" "example-name" {
  ami                    = var.ami != "" ? var.ami : data.aws_ami.amazon_linux_2.id
  instance_type          = var.instance_type
  vpc_security_group_ids = [aws_security_group.web_sg.id]
  subnet_id              = aws_subnet.public[0].id
  key_name               = var.key_pair_name != "" ? var.key_pair_name : null

  user_data = file("${path.module}/user-data-az.sh")

  tags = {
    Name = "${var.project_name}-example-instance"
  }
}