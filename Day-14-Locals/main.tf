variable "region" {
  type = string
  default = "ap-south-2"
}


locals {
    region        = var.region
  instance_type = "t3.micro"
  ami_id         = "ami-01e04dba04096a3ca"
}


resource "aws_instance" "instance" {
  ami           = local.ami_id
  instance_type = local.instance_type
}