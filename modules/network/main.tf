# Subnet CIDR blocks derived from the VPC CIDR
# Tens digit identifies the tier, units digit identifies the AZ
locals {
  public_subnet_cidrs = {
    for i, az in var.availability_zones :
    az => cidrsubnet(var.vpc_cidr, 8, i + 1)
  }

  private_app_subnet_cidrs = {
    for i, az in var.availability_zones :
    az => cidrsubnet(var.vpc_cidr, 8, i + 11)
  }

  private_data_subnet_cidrs = {
    for i, az in var.availability_zones :
    az => cidrsubnet(var.vpc_cidr, 8, i + 21)
  }
}

# VPC hosting the load balancer, ECS tasks and RDS database
resource "aws_vpc" "main" {
  cidr_block           = var.vpc_cidr
  enable_dns_support   = true
  enable_dns_hostnames = true

  tags = {
    Name = "${var.project_name}-vpc"
  }
}

# Public subnets for the Application Load Balancer
resource "aws_subnet" "public" {
  for_each = local.public_subnet_cidrs

  vpc_id                  = aws_vpc.main.id
  cidr_block              = each.value
  availability_zone       = each.key
  map_public_ip_on_launch = false

  tags = {
    Name = "${var.project_name}-public-${each.key}"
    Tier = "public"
  }
}

# Private subnets for ECS tasks
resource "aws_subnet" "private_app" {
  for_each = local.private_app_subnet_cidrs

  vpc_id                  = aws_vpc.main.id
  cidr_block              = each.value
  availability_zone       = each.key
  map_public_ip_on_launch = false

  tags = {
    Name = "${var.project_name}-private-app-${each.key}"
    Tier = "private-app"
  }
}

# Private subnets for the RDS database
resource "aws_subnet" "private_data" {
  for_each = local.private_data_subnet_cidrs

  vpc_id                  = aws_vpc.main.id
  cidr_block              = each.value
  availability_zone       = each.key
  map_public_ip_on_launch = false

  tags = {
    Name = "${var.project_name}-private-data-${each.key}"
    Tier = "private-data"
  }
}

# Internet Gateway for public subnets
resource "aws_internet_gateway" "main" {
  vpc_id = aws_vpc.main.id

  tags = {
    Name = "${var.project_name}-igw"
  }
}

# Public route table with Internet access
resource "aws_route_table" "public" {
  vpc_id = aws_vpc.main.id

  route {
    cidr_block = "0.0.0.0/0"
    gateway_id = aws_internet_gateway.main.id
  }

  tags = {
    Name = "${var.project_name}-public-rt"
    Tier = "public"
  }
}

# Associate public subnets with the public route table
resource "aws_route_table_association" "public" {
  for_each = aws_subnet.public

  subnet_id      = each.value.id
  route_table_id = aws_route_table.public.id
}

# Elastic IP for the NAT Gateway
resource "aws_eip" "nat" {
  # Cost control: set enable_nat_gateway to false when suspended to reduce costs
  count = var.enable_nat_gateway ? 1 : 0

  domain = "vpc"

  tags = {
    Name = "${var.project_name}-nat-eip"
  }
}

# NAT Gateway for private app subnets.
resource "aws_nat_gateway" "main" {
  # Cost control: set enable_nat_gateway to false when suspended to reduce costs
  count = var.enable_nat_gateway ? 1 : 0

  allocation_id = aws_eip.nat[0].id
  subnet_id     = aws_subnet.public[var.availability_zones[0]].id

  tags = {
    Name = "${var.project_name}-nat"
  }

  depends_on = [aws_internet_gateway.main]
}

# Private app route table
resource "aws_route_table" "private_app" {
  vpc_id = aws_vpc.main.id

  tags = {
    Name = "${var.project_name}-private-app-rt"
    Tier = "private-app"
  }
}

# Default route from private app subnets to the NAT Gateway
resource "aws_route" "private_app_nat" {
  # Cost control: route is created only when the NAT Gateway is enabled
  count = var.enable_nat_gateway ? 1 : 0

  route_table_id         = aws_route_table.private_app.id
  destination_cidr_block = "0.0.0.0/0"
  nat_gateway_id         = aws_nat_gateway.main[0].id
}

# Associate private app subnets with the private app route table
resource "aws_route_table_association" "private_app" {
  for_each = aws_subnet.private_app

  subnet_id      = each.value.id
  route_table_id = aws_route_table.private_app.id
}

# Private data route table with no Internet route
resource "aws_route_table" "private_data" {
  vpc_id = aws_vpc.main.id

  tags = {
    Name = "${var.project_name}-private-data-rt"
    Tier = "private-data"
  }
}

# Associate private data subnets with the private data route table
resource "aws_route_table_association" "private_data" {
  for_each = aws_subnet.private_data

  subnet_id      = each.value.id
  route_table_id = aws_route_table.private_data.id
}