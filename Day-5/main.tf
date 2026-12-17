resource "aws_vpc" "test" {
  cidr_block = "10.0.0.0/16"
  tags = {
    Name = "test_vpc"
  }
}

resource "aws_subnet" "subnet_public" {
    vpc_id     = aws_vpc.test.id
    cidr_block = "10.0.0.0/24"
    tags = {
      Name = "test_subnet_public"
    }
  }

resource "aws_subnet" "subnet_private" {
    vpc_id     = aws_vpc.test.id
    cidr_block = "10.0.1.0/24"
    tags = {
      Name = "test_subnet_private"
    }
  }
resource "aws_subnet" "subnet_private_2" {
    vpc_id     = aws_vpc.test.id
    cidr_block = "10.0.2.0/24"
    tags = {
      Name = "test_subnet_private_2"
    }
  }

resource "aws_internet_gateway" "test_igw" {
    vpc_id = aws_vpc.test.id
    tags = {
      Name = "test_igw"
    }
  } 

  resource "aws_route_table" "test_route_table" {
    vpc_id = aws_vpc.test.id
    route {
      cidr_block = "0.0.0.0/0"
      gateway_id = aws_internet_gateway.test_igw.id
    }

    tags = {
      Name = "test_route_table"
    }
  }

  resource "aws_route_table_association" "test_route_table_association" {
    subnet_id      = aws_subnet.subnet_public.id
   route_table_id = aws_route_table.test_route_table.id
  }

  resource "aws_security_group" "test_sg" {
    name        = "test_sg"
    description = "Allow SSH and HTTP"
    vpc_id      = aws_vpc.test.id
  

    ingress {
      from_port   = 22
      to_port     = 22
      protocol    = "tcp"
      cidr_blocks = ["0.0.0.0/0"]
    }
    
    ingress {
      from_port   = 80
      to_port     = 80
      protocol    = "tcp"
      cidr_blocks = ["0.0.0.0/0"]
    }

    
   
    egress {
      from_port   = 0
      to_port     = 0
      protocol    = "-1"
      cidr_blocks = ["0.0.0.0/0"]
    }
  }


  resource "aws_instance" "punblic_ec2" {
    ami           = "ami-00f520ee0512d18fc"
    instance_type = "t2.medium"
    subnet_id     = aws_subnet.subnet_public.id
    security_groups = [aws_security_group.test_sg.id]
    tags = {
      Name = "public_instance-1"
    }
    
  }

  

  resource "aws_s3_bucket" "test_bucket" {
  bucket = "test-bucket-rohan-adat-terraform"
  #acl    = "private"
}
  
resource "aws_db_subnet_group" "test_db_subnet_group" {
    name       = "test-db-subnet-group"
    subnet_ids = [aws_subnet.subnet_private.id, aws_subnet.subnet_private_2.id]
    tags = {
      Name = "test-db-subnet-group"
    }
  }

  resource "aws_db_instance" "primary" {
    allocated_storage    = 20
    storage_type         = "gp2"
    engine               = "mysql"
    engine_version       = "8.0"
    instance_class       = "db.t3.micro"
    identifier           = "mydb"
    username             = "admin"
    password             = "password123"
    backup_retention_period = 7
    #parameter_group_name = "default.mysql8.0"
    skip_final_snapshot  = true
    vpc_security_group_ids = [aws_security_group.test_sg.id]
    db_subnet_group_name   = aws_db_subnet_group.test_db_subnet_group.name
  }

 
