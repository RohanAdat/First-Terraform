resource "aws_vpc" "dev" {
  cidr_block = "10.0.0.0/16"
  tags = {
    Name = "dev_vpc"
  } 
}

resource "aws_subnet" "dev_subnet" {
  vpc_id     = aws_vpc.dev.id
  cidr_block = "10.0.0.0/24"
  tags = {
    Name = "dev_subnet"
  }
}

resource "aws_instance" "dev_instance" {
  ami           = "ami-0b371e9137cb26847"
  instance_type = "t2.medium"
  subnet_id     = aws_subnet.dev_subnet.id
  tags = {
    Name = "rohan_instance"
  }
}
