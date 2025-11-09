terraform {
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 6.0"
    }
  }
}

provider "aws" {
  region = var.region
}

resource "aws_vpc" "alex_vpc_v2" {
  cidr_block = var.vpc_cidr
  instance_tenancy = "default"
  tags = {
    Name = var.vpc_name
  }
}

resource "aws_subnet" "alex_subnet_public_v2" {
  vpc_id            = aws_vpc.alex_vpc_v2.id
  cidr_block       = var.subnet_cidr
  availability_zone = var.availability_zone
  tags = {
    Name = var.subnet_name
  }
}

resource "aws_internet_gateway" "alex_igw_v2" {
  vpc_id = aws_vpc.alex_vpc_v2.id
  tags = {
    Name = "alex-igw_v2"
  }
}

resource "aws_route_table" "alex_rt_v2" {
  vpc_id = aws_vpc.alex_vpc_v2.id
    
    route {
        cidr_block = "0.0.0.0/0"
        gateway_id = aws_internet_gateway.alex_igw_v2.id
    }
  
  tags = {
    Name = "alex-rt_v2"
  }
}

resource "aws_route_table_association" "a_v2" {
  subnet_id      = aws_subnet.alex_subnet_public_v2.id
  route_table_id = aws_route_table.alex_rt_v2.id
}


resource "aws_security_group" "alex_sg_v2" {
    name        = "alex_sg_v2"
    description = "Allow SSH and HTTP"
    vpc_id      = aws_vpc.alex_vpc_v2.id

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
        Name = "alex_sg_v2"
    }
    }

resource "aws_instance" "alex_ec2_instance_v2" {
    ami           = var.ami_id
    instance_type = var.instance_type
    subnet_id     = aws_subnet.alex_subnet_public_v2.id
    vpc_security_group_ids = [aws_security_group.alex_sg_v2.id]
    
    tags = {
        Name = "alex-ec2-instance_v2"
    }
    }