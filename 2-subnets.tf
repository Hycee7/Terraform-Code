resource "aws_subnet" "public-us-east-2a" {
  vpc_id = aws_vpc.main-vpc.id
  # step 1: make VPC
  # step 2: get VPC ID
  # step 3: add VPC ID into vpc_id argument in this subnet
  # which VPC to create subnet in

  cidr_block              = "10.70.1.0/24"
  availability_zone       = "us-east-2a"
  map_public_ip_on_launch = true

  tags = {
    Name = "public-subnet-us-east-2a"
  }
}


resource "aws_subnet" "public-us-east-2b" {
  vpc_id                  = aws_vpc.main-vpc.id
  cidr_block              = "10.70.2.0/24"
  availability_zone       = "us-east-2b" # specify AZ
  map_public_ip_on_launch = true         # allow public IPS to be assigned

  tags = {
    Name = "public-subnet-us-east-2b"
  }
}


resource "aws_subnet" "public-us-east-2c" {
  vpc_id                  = aws_vpc.main-vpc.id
  cidr_block              = "10.70.3.0/24"
  availability_zone       = "us-east-2c" # specify AZ
  map_public_ip_on_launch = true         # allow public IPS to be assigned

  tags = {
    Name = "public-subnet-us-east-2c"
  }
}


resource "aws_subnet" "private-us-east-2a" {
  vpc_id                  = aws_vpc.main-vpc.id
  cidr_block              = "10.70.11.0/24"
  availability_zone       = "us-east-2a" # specify AZ
  map_public_ip_on_launch = false

  tags = {
    Name = "private-subnet-us-east-2a"
  }
}


resource "aws_subnet" "private-us-east-2b" {
  vpc_id                  = aws_vpc.main-vpc.id
  cidr_block              = "10.70.12.0/24"
  availability_zone       = "us-east-2b" # specify AZ
  map_public_ip_on_launch = false

  tags = {
    Name = "private-subnet-us-east-2b"
  }
}


resource "aws_subnet" "private-us-east-2c" {
  vpc_id                  = aws_vpc.main-vpc.id
  cidr_block              = "10.70.13.0/24"
  availability_zone       = "us-east-2c" # specify AZ
  map_public_ip_on_launch = false

  tags = {
    Name = "private-subnet-us-east-2c"
  }
}

  