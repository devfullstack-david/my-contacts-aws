resource "aws_vpc" "my-contacts-vpc" {
  cidr_block           = var.cidr_vpc
  enable_dns_support   = true
  enable_dns_hostnames = true

  tags = {
    Name = "my-contacts-vpc"
  }
}

resource "aws_subnet" "my-contacts-subnet-one" {
  vpc_id     = aws_vpc.my-contacts-vpc.id
  cidr_block = var.cidr_subnet_one

  tags = {
    Name = "my-contacts-subnet-one"
  }
}

resource "aws_subnet" "my-contacts-subnet-two" {
  vpc_id            = aws_vpc.my-contacts-vpc.id
  cidr_block        = var.cidr_subnet_two
  availability_zone = "sa-east-1c"

  tags = {
    Name = "my-contacts-subnet-two"
  }
}

resource "aws_internet_gateway" "my-contacts-igw" {
  vpc_id = aws_vpc.my-contacts-vpc.id

  tags = {
    Name = "my-contacts-igw"
  }
}

resource "aws_route_table" "my-contacts-rt" {
  vpc_id = aws_vpc.my-contacts-vpc.id

  route {
    cidr_block = var.cidr_block_route_table
    gateway_id = aws_internet_gateway.my-contacts-igw.id
  }

  tags = {
    Name = "my-contacts-rt"
  }
}

resource "aws_route_table_association" "my-contacts-rta" {
  subnet_id      = aws_subnet.my-contacts-subnet-one.id
  route_table_id = aws_route_table.my-contacts-rt.id
}

resource "aws_route_table_association" "my-contacts-rta-two" {
  subnet_id      = aws_subnet.my-contacts-subnet-two.id
  route_table_id = aws_route_table.my-contacts-rt.id
}

resource "aws_security_group" "my-contacts-sg" {
  name        = "my-contacts-sg"
  description = "Allow access to resources in My Contact AWS infrastructure"
  vpc_id      = aws_vpc.my-contacts-vpc.id

  ingress {
    from_port   = var.ingress_ssh_port
    to_port     = var.ingress_ssh_port
    protocol    = "tcp"
    cidr_blocks = var.ingress_cidr_blocks
  }

  # API
  ingress {
    from_port   = 3001
    to_port     = 3001
    protocol    = "tcp"
    cidr_blocks = var.ingress_cidr_blocks
  }

  # POSTGRESQL
  # EM PRODUÇÃO COLOCARIA APENAS O BACKEND LIBERADO
  ingress {
    from_port   = 5432
    to_port     = 5432
    protocol    = "tcp"
    cidr_blocks = var.ingress_cidr_blocks
  }

  egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }

  tags = {
    Name = "my-contacts-sg"
  }
}
