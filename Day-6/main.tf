resource "aws_instance" "model_instance" {
  ami           = var.ami
  instance_type = var.instance_type
  availability_zone = var.availability_zone

  tags = {
    Name = var.instance_name
  }
  
}