provider "aws" {
  region = "us-west-1"
}


data "aws_vpc" "prod" {
  tags = {
    Name = "prod-vpc"
  }
}


data "aws_security_group" "prod_sg" {
  tags = {
    Name = "prod-sg"
  }
}


data "aws_subnets" "prod" {
  filter {
    name   = "vpc-id"
    values = [data.aws_vpc.prod.id]
  }
}


data "aws_ami" "ubuntu" {
  most_recent = true

  owners = ["099720109477"] # Canonical

  filter {
    name   = "name"
    values = ["ubuntu/images/hvm-ssd/ubuntu-jammy-22.04-amd64-server-*"]
  }
}


resource "aws_instance" "app" {
  ami           = data.aws_ami.ubuntu.id
  instance_type = "t2.micro"

  subnet_id = data.aws_subnets.prod.ids[0]

  vpc_security_group_ids = [
    data.aws_security_group.prod_sg.id
  ]

  tags = {
    Name = "app-server"
  }
}
