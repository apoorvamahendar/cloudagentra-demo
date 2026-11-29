data "aws_subnet" "stag25_public_subnet" {
  filter {
    name   = "tag:Name"
    values = ["stag25-public-subnet"]
  }
}

data "aws_security_group" "stag25_sg" {
  name   = "stag25-sg"
  vpc_id = data.aws_subnet.stag25_public_subnet.vpc_id
}

data "aws_ami" "ubuntu_2204" {
  most_recent = true
  owners      = ["099720109477"] # Canonical

  filter {
    name   = "name"
    values = ["ubuntu/images/hvm-ssd/ubuntu-jammy-22.04-amd64-server-*"]
  }

  filter {
    name   = "virtualization-type"
    values = ["hvm"]
  }
}

resource "tls_private_key" "stag25_private_key" {
  algorithm = "RSA"
  rsa_bits  = 4096
}

resource "aws_key_pair" "stag25_key" {
  key_name   = "stag25-key"
  public_key = tls_private_key.stag25_private_key.public_key_openssh

  tags = {
    Name = "stag25-key"
  }
}

resource "local_file" "stag25_private_key_file" {
  content         = tls_private_key.stag25_private_key.private_key_pem
  filename        = "${path.module}/stag25-key.pem"
  file_permission = "0600"
}

resource "aws_instance" "stag25_web_server" {
  ami                    = data.aws_ami.ubuntu_2204.id
  instance_type          = "t2.micro"
  subnet_id              = data.aws_subnet.stag25_public_subnet.id
  vpc_security_group_ids = [data.aws_security_group.stag25_sg.id]
  key_name               = aws_key_pair.stag25_key.key_name

  tags = {
    Name = "stag25-web-server"
  }
}

output "instance_id" {
  description = "ID of the stag25-web-server instance"
  value       = aws_instance.stag25_web_server.id
}

output "key_pair_name" {
  description = "Name of the registered AWS key pair"
  value       = aws_key_pair.stag25_key.key_name
}

output "private_key_file" {
  description = "Path of the generated private key .pem file"
  value       = local_file.stag25_private_key_file.filename
}