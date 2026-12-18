variable "ami" {
  description = "The AMI to use for the instance"
  type        = string  
  default     = ""

}

variable "instance_type" {
  description = "The type of instance to use"
  type        = string
  default     = ""
}

variable "availability_zone" {
  description = "The availability zone to launch the instance in"
  type        = string
  default     = ""
}

variable "instance_name" {
  description = "The name tag for the instance"
  type        = string
  default     = ""
}