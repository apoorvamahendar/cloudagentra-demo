# ============================================================
# VPC
# ============================================================
resource "aws_vpc" "testing1256782" {
  cidr_block           = "10.0.0.0/16"
  enable_dns_hostnames = true
  enable_dns_support   = true

  tags = {
    Name  = "testing1256782"
    Stack = "network"
  }
}

# ============================================================
# Public Subnet
# ============================================================
resource "aws_subnet" "public_subnet_1a" {
  vpc_id                  = aws_vpc.testing1256782.id
  cidr_block              = "10.0.1.0/24"
  availability_zone       = "ap-south-1a"
  map_public_ip_on_launch = true

  tags = {
    Name  = "testing1256782-public-subnet-1a"
    Stack = "network"
  }
}

# ============================================================
# Internet Gateway
# ============================================================
resource "aws_internet_gateway" "igw" {
  vpc_id = aws_vpc.testing1256782.id

  tags = {
    Name  = "testing1256782-igw"
    Stack = "network"
  }
}

# ============================================================
# Route Table (public - default route → IGW)
# ============================================================
resource "aws_route_table" "public_rtb" {
  vpc_id = aws_vpc.testing1256782.id

  route {
    cidr_block = "0.0.0.0/0"
    gateway_id = aws_internet_gateway.igw.id
  }

  tags = {
    Name  = "testing1256782-rtb-public"
    Stack = "network"
  }
}

# ============================================================
# Route Table Association - public subnet ↔ public route table
# ============================================================
resource "aws_route_table_association" "public_rtb_assoc" {
  subnet_id      = aws_subnet.public_subnet_1a.id
  route_table_id = aws_route_table.public_rtb.id
}

# ============================================================
# Security Group shell (rules attached separately per best practice)
# ============================================================
resource "aws_security_group" "sg" {
  name        = "testing1256782-sg"
  description = "Allow HTTP and SSH inbound"
  vpc_id      = aws_vpc.testing1256782.id

  tags = {
    Name  = "testing1256782-sg"
    Stack = "network"
  }
}

# Inbound - SSH (port 22)
resource "aws_vpc_security_group_ingress_rule" "ssh" {
  security_group_id = aws_security_group.sg.id
  cidr_ipv4         = "0.0.0.0/0"
  from_port         = 22
  to_port           = 22
  ip_protocol       = "tcp"

  tags = {
    Name  = "testing1256782-sg-ssh"
    Stack = "network"
  }
}

# Inbound - HTTP (port 80)
resource "aws_vpc_security_group_ingress_rule" "http" {
  security_group_id = aws_security_group.sg.id
  cidr_ipv4         = "0.0.0.0/0"
  from_port         = 80
  to_port           = 80
  ip_protocol       = "tcp"

  tags = {
    Name  = "testing1256782-sg-http"
    Stack = "network"
  }
}

# Outbound - all traffic
resource "aws_vpc_security_group_egress_rule" "all_outbound" {
  security_group_id = aws_security_group.sg.id
  cidr_ipv4         = "0.0.0.0/0"
  ip_protocol       = "-1"

  tags = {
    Name  = "testing1256782-sg-egress-all"
    Stack = "network"
  }
}

# ============================================================
# Outputs - consumed by the compute stack via data sources
# ============================================================
output "vpc_id" {
  description = "ID of VPC testing1256782"
  value       = aws_vpc.testing1256782.id
}

output "public_subnet_1a_id" {
  description = "ID of the public subnet in ap-south-1a"
  value       = aws_subnet.public_subnet_1a.id
}

output "internet_gateway_id" {
  description = "ID of the Internet Gateway"
  value       = aws_internet_gateway.igw.id
}

output "public_route_table_id" {
  description = "ID of the public route table"
  value       = aws_route_table.public_rtb.id
}

output "security_group_id" {
  description = "ID of security group testing1256782-sg"
  value       = aws_security_group.sg.id
}