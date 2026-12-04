resource "aws_instance" "name" {
   ami           = "ami-01e04dba04096a3ca"
  instance_type = "t3.micro"
tags = {
    Name = "MyInstance"
  }
  

}

resource "aws_s3_bucket" "name" {   
  bucket = "myyshsksnaksndl"

  tags = {
    Name        = "My bucket"
    Environment = "Dev"
  }
}


#We can use the target option to apply changes to specific resources. In this example, we are using the target option to apply changes only to the aws_instance resource.

#terraform apply -target=aws_instance.name
#terraform apply -target=aws_s3_bucket.name
