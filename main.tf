provider "aws" {
  region  = "ca-central-1"
  profile = "terraform-ec2"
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
  name        = "web-server-ec2-sg"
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
    Name = "sg-web-server"
  }
}

resource "aws_instance" "web_server" {
  ami           = data.aws_ami.debian.id
  instance_type = "t3.micro"

  vpc_security_group_ids = [aws_security_group.web_server_sg.id]

  user_data = file("${path.module}/data/user-data.sh")

  tags = {
    Name = "ec2-web-server"
  }
}

output "web_server_url" {
  description = "URL to access the web server"
  value       = "http://${aws_instance.web_server.public_ip}"
}
