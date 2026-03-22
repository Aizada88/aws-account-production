provider "aws" {
  region = "us-west-1"
}

resource "aws_vpc" "prod" {
  cidr_block = "10.0.0.0/16"

  tags = {
    Name = "prod-vpc"
  }
}

# 🔹 Добавляем subnet
resource "aws_subnet" "prod_subnet" {
  vpc_id                  = aws_vpc.prod.id
  cidr_block              = "10.0.1.0/24"
  map_public_ip_on_launch = true

  tags = {
    Name = "prod-subnet"
  }
}
