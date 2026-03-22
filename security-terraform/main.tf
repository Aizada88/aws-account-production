provider "aws" {
  region = "us-west-1"
}

data "aws_vpc" "prod" {
  tags = {
    Name = "prod-vpc"
  }
}

resource "aws_security_group" "prod_sg" {
  name        = "prod-sg"
  description = "Allow SSH"
  vpc_id      = data.aws_vpc.prod.id

  ingress {
    from_port   = 22
    to_port     = 22
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }

  egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }

  tags = {
    Name = "prod-sg"
  }
}
