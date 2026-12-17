resource "aws_instance" "target_command" {
    ami           = "ami-00f520ee0512d18fc"
    instance_type = "t2.medium"
    tags = {
      Name = "target_instance-1"
    }
}

resource "aws_s3_bucket" "target_command" {
    bucket = "bucket-rohan-adat-terraform-target-command"

    
}