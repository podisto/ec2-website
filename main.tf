provider "aws" {
  region = var.region
}

data "aws_ami" "debian" {
  most_recent = true

  filter {
    name   = "name"
    values = ["debian-13-amd64-*"]
  }

  filter {
    name   = "virtualization-type"
    values = ["hvm"]
  }

  owners = ["136693071363"]
}

resource "aws_security_group" "web_server_sg" {
  name        = var.sg_name
  description = "Allow HTTP and SSH inbound and outbound traffic from anywhere"

  ingress {
    description = "HTTP from anywhere"
    from_port   = 80
    to_port     = 80
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }

  egress {
    description = "Allow outbound traffic"
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }

  tags = {
    Name = var.sg_name
  }
}

resource "aws_instance" "web_server" {
  ami           = data.aws_ami.debian.id
  instance_type = var.instance_type

  vpc_security_group_ids = [aws_security_group.web_server_sg.id]

  user_data = file("${path.module}/data/user-data.sh")

  tags = {
    Name = var.instance_name
  }
}

module "tf_state" {
  source      = "./modules/tf-state-management"
  bucket_name = "ec2-website-tf-state-bucket"
}