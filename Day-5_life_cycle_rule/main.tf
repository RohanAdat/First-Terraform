resource "aws_instance" "life_cycle_rule" {
    ami           = "ami-00f520ee0512d18fc"
    instance_type = "t2.medium"
    tags = {
      Name = "life_cycle_instance-1"
    }

    lifecycle {
      create_before_destroy = true
      # prevent_destroy = true,
ignore_changes = [ tags,ami ]
    }

  
}