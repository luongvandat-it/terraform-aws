resource "aws_vpc" "dev-donation" {
  cidr_block           = "10.0.0.0/16"
  enable_dns_hostnames = true
  enable_dns_support   = true

  tags = {
    Name = "dev"
  }
}

resource "aws_subnet" "dev-donation-subnet" {
  vpc_id                  = aws_vpc.dev-donation.id
  cidr_block              = "10.0.1.0/24"
  map_public_ip_on_launch = true
  availability_zone       = "ap-southeast-1a"

  tags = {
    Name = "dev"
  }
}

resource "aws_internet_gateway" "dev-donation-igw" {
  vpc_id = aws_vpc.dev-donation.id

  tags = {
    Name = "dev"
  }
}

resource "aws_route_table" "dev-donation-rtb" {
  vpc_id = aws_vpc.dev-donation.id

  tags = {
    Name = "dev"
  }
}

resource "aws_route" "dev-donation-rtb-igw" {
  route_table_id         = aws_route_table.dev-donation-rtb.id
  destination_cidr_block = "0.0.0.0/0"
  gateway_id             = aws_internet_gateway.dev-donation-igw.id
}

resource "aws_route_table_association" "dev-donation-rtb-association" {
  subnet_id      = aws_subnet.dev-donation-subnet.id
  route_table_id = aws_route_table.dev-donation-rtb.id
}

resource "aws_security_group" "dev-donation-sg" {
  name        = "dev-donation-sg"
  description = "dev donation security group"
  vpc_id      = aws_vpc.dev-donation.id

  ingress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }

  egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }
}