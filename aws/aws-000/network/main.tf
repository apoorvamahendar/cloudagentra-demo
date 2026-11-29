data "aws_availability_zones" "available" {
  state = "available"

  filter {
    name   = "opt-in-status"
    values = ["opt-in-not-required"]
  }
}

resource "aws_vpc" "vpc" {
  cidr_block = "10.0.0.0/16"

  tags = {
    Name = "test219"
  }
}

resource "aws_subnet" "public_subnet" {
  vpc_id            = aws_vpc.vpc.id
  cidr_block        = "10.0.1.0/24"
  availability_zone = data.aws_availability_zones.available.names[0]

  tags = {
    Name = "test219-public-subnet"
  }
}

resource "aws_internet_gateway" "internet_gateway" {
  vpc_id = aws_vpc.vpc.id

  tags = {
    Name = "test219-igw"
  }
}

resource "aws_route_table" "public_route_table" {
  vpc_id = aws_vpc.vpc.id

  route {
    cidr_block = "0.0.0.0/0"
    gateway_id = aws_internet_gateway.internet_gateway.id
  }

  tags = {
    Name = "test219-public-rt"
  }
}

resource "aws_route_table_association" "route_table_association" {
  subnet_id      = aws_subnet.public_subnet.id
  route_table_id = aws_route_table.public_route_table.id
}

resource "aws_security_group" "security_group" {
  name        = "test219-sg"
  description = "Security group for test219 web server"
  vpc_id      = aws_vpc.vpc.id

  ingress {
    description = "HTTP"
    from_port   = 80
    to_port     = 80
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }

  ingress {
    description = "SSH"
    from_port   = 22
    to_port     = 22
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }

  egress {
    description = "All outbound traffic"
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }

  tags = {
    Name = "test219-sg"
  }
}

resource "aws_vpc" "stag25_vpc" {
  cidr_block = "10.0.0.0/16"

  tags = {
    Name = "stag25"
  }
}

resource "aws_subnet" "stag25_public_subnet" {
  vpc_id                  = aws_vpc.stag25_vpc.id
  cidr_block              = "10.0.1.0/24"
  availability_zone       = data.aws_availability_zones.available.names[0]
  map_public_ip_on_launch = true

  tags = {
    Name = "stag25-public-subnet"
  }
}

resource "aws_internet_gateway" "stag25_igw" {
  vpc_id = aws_vpc.stag25_vpc.id

  tags = {
    Name = "stag25-igw"
  }
}

resource "aws_route_table" "stag25_public_rt" {
  vpc_id = aws_vpc.stag25_vpc.id

  route {
    cidr_block = "0.0.0.0/0"
    gateway_id = aws_internet_gateway.stag25_igw.id
  }

  tags = {
    Name = "stag25-public-rt"
  }
}

resource "aws_route_table_association" "stag25_public_rt_association" {
  subnet_id      = aws_subnet.stag25_public_subnet.id
  route_table_id = aws_route_table.stag25_public_rt.id
}

resource "aws_security_group" "stag25_sg" {
  name        = "stag25-sg"
  description = "Security group for stag25 web server"
  vpc_id      = aws_vpc.stag25_vpc.id

  tags = {
    Name = "stag25-sg"
  }
}

resource "aws_vpc_security_group_ingress_rule" "stag25_sg_ingress_http" {
  security_group_id = aws_security_group.stag25_sg.id
  description       = "HTTP"
  cidr_ipv4         = "0.0.0.0/0"
  from_port         = 80
  to_port           = 80
  ip_protocol       = "tcp"

  tags = {
    Name = "stag25-sg-ingress-http"
  }
}

resource "aws_vpc_security_group_ingress_rule" "stag25_sg_ingress_ssh" {
  security_group_id = aws_security_group.stag25_sg.id
  description       = "SSH"
  cidr_ipv4         = "0.0.0.0/0"
  from_port         = 22
  to_port           = 22
  ip_protocol       = "tcp"

  tags = {
    Name = "stag25-sg-ingress-ssh"
  }
}

resource "aws_vpc_security_group_egress_rule" "stag25_sg_egress_all" {
  security_group_id = aws_security_group.stag25_sg.id
  description       = "All outbound traffic"
  cidr_ipv4         = "0.0.0.0/0"
  ip_protocol       = "-1"

  tags = {
    Name = "stag25-sg-egress-all"
  }
}