variable "dev" {
  type = bool
  default = false
}

resource "aws_instance" "instance" {
  ami           = "ami-01e04dba04096a3ca"
  instance_type = "t3.micro"
  count = var.dev ? 1 : 0
}

#true = 1 instance will be created
#false = 0 instance will be created


#********************Second condition*****************************

variable "aws_region" {
    description = "The AWS region to create resources in"
  type = string
  nullable = false
  default = "ap-south-2"

  validation {
    condition = contains(["ap-south-2", "us-east-1", "us-west-1"], var.aws_region)
    error_message = "The AWS region must be one of: ap-south-2, us-east-1, us-west-1"
  }
}


provider "aws" {
  region = var.aws_region
}

resource "aws_s3_bucket" "bucket" {
  bucket = "myyshsksnaksndl"
  
}