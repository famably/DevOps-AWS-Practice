provider "aws" {
  region = "eu-north-1"
}

# 1. Create a Security Group
resource "aws_security_group" "allow_ssh_icmp" {
  name        = "allow_ssh_icmp"
  description = "Allow SSH and ICMP"
  vpc_id      = data.aws_vpc.default.id

  ingress {
    description = "Allow SSH"
    from_port   = 22
    to_port     = 22
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]   # Allow SSH from anywhere (for testing)
  }

  ingress {
    description = "Allow ICMP (ping)"
    from_port   = -1
    to_port     = -1
    protocol    = "icmp"
    cidr_blocks = ["0.0.0.0/0"]
  }

  egress {
    description = "Allow all outbound"
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }
}

# 2️. Fetch default VPC info
data "aws_vpc" "default" {
  default = true
}

# 3️. Create EC2 instance and attach SG
resource "aws_instance" "control-node" {
  ami                    = "ami-0a716d3f3b16d290c"
  instance_type          = "t3.micro"
  key_name               = "KEY_NAME"
  vpc_security_group_ids = [aws_security_group.allow_ssh_icmp.id]

  tags = {
    Name = "Terraform-EC2-contol-node"
  }
}

resource "aws_instance" "web1" {
  ami                    = "ami-0a716d3f3b16d290c"
  instance_type          = "t3.micro"
  key_name               = "KEY_NAME"
  vpc_security_group_ids = [aws_security_group.allow_ssh_icmp.id]

  tags = {
    Name = "Terraform-EC2-web1"
  }
}

resource "aws_instance" "web2" {
  ami                    = "ami-0a716d3f3b16d290c"
  instance_type          = "t3.micro"
  key_name               = "KEY_NAME"
  vpc_security_group_ids = [aws_security_group.allow_ssh_icmp.id]

  tags = {
    Name = "Terraform-EC2-web2"
  }
}
