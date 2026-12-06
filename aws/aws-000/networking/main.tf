data "aws_security_group" "stag25_sg" {
  name = "stag25-sg"
}

data "aws_internet_gateway" "stag25_igw" {
  filter {
    name   = "tag:Name"
    values = ["stag25-igw"]
  }
}

data "aws_instance" "stag25_web_server" {
  filter {
    name   = "tag:Name"
    values = ["stag25-web-server"]
  }

  filter {
    name   = "instance-state-name"
    values = ["pending", "running"]
  }
}

resource "aws_eip" "stag25_eip" {
  domain   = "vpc"
  instance = data.aws_instance.stag25_web_server.id

  tags = {
    Name = "stag25-eip"
  }

  depends_on = [data.aws_internet_gateway.stag25_igw]
}
