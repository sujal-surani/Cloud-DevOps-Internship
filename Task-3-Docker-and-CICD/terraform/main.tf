terraform {
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 6.0"
    }
  }
}

provider "aws" {
  region = "ap-south-1"
}

resource "aws_key_pair" "docker_ec2_key" {
  key_name      = "task3-server-key"
  public_key    = file("t2key.pub")
}

resource "aws_security_group" "docker_ec2_sg" {
  name        = "task3-docker-ec2-sg"
  description = "Allow SSH, HTTP, and port 8080 for Docker app"

  ingress {
    from_port   = 80
    to_port     = 80
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }

  ingress {
    from_port   = 22
    to_port     = 22
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }
  ingress {
    from_port   = 8080
    to_port     = 8080
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }

  egress{
    from_port   = 0
    to_port     = 0 
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }

}

resource "aws_instance" "docker_ec2_instance" {
  ami           = "ami-01a00762f46d584a1" 
  instance_type = "t3.micro"
  key_name      = aws_key_pair.docker_ec2_key.key_name
  security_groups = [aws_security_group.docker_ec2_sg.name]

  tags = {
    Name = "Task3-Docker-CICD-Server"
  }
}