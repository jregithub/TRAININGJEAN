# Create a VPC
resource "aws_vpc" "main" {
  cidr_block = var.vpc_cidr
  tags       = var.vpc_tags
}

# create public subnets
resource "aws_subnet" "public" {
  count             = length(var.pub_cidrs)
  vpc_id            = aws_vpc.main.id
  cidr_block        = var.pub_cidrs[count.index]
  availability_zone = data.aws_availability_zones.az.names[count.index]
  tags = {
    Name = "Public-${count.index + 1}"
  }


}

# create internet gatway

resource "aws_internet_gateway" "main" {
  vpc_id = aws_vpc.main.id
}

# create route table for public subnets
resource "aws_route_table" "public" {
  vpc_id = aws_vpc.main.id

  route {
    cidr_block = "0.0.0.0/0"
    gateway_id = aws_internet_gateway.main.id
  }



  tags = {
    Name = "public-router"
  }
}

# Associate route table with public subnets
resource "aws_route_table_association" "public" {
  count = length(var.pub_cidrs)
  subnet_id      = aws_subnet.public.*.id[count.index]
  route_table_id = aws_route_table.public.id
}

# create private subnets
resource "aws_subnet" "private" {
  count             = length(var.pri_cidrs)
  vpc_id            = aws_vpc.main.id
  cidr_block        = var.pri_cidrs[count.index]
  availability_zone = data.aws_availability_zones.az.names[count.index]
  tags = {
    Name = "PublicPrivate-${count.index + 1}"
  }


}

# create route table for private subnets
resource "aws_route_table" "private" {
  vpc_id = aws_vpc.main.id

  route {
    cidr_block = "0.0.0.0/0"
    gateway_id = aws_internet_gateway.main.id
  }



  tags = {
    Name = "private-router"
  }
}

# Associate route table with private subnets
resource "aws_route_table_association" "private" {
  count = length(var.pub_cidrs)
  subnet_id      = aws_subnet.public.*.id[count.index]
  route_table_id = aws_route_table.public.id
}