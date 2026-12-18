module "dev" {
    source = "../module/ec2"
    ami = "ami-0c55b159cbfafe1f0"
    instance_type = "t2.micro"
    availability_zone = "us-east-1a"
    instance_name = "dev-instance"  
}