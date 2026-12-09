resource "aws_instance" "name" {
  ami           = "ami-0a87d67ff218f4b4e"
  instance_type = "t3.micro"

  tags = {
    Name = "dev"
  }
}


resource "aws_s3_bucket" "my_bucket" {
  bucket = "s3bucketsushmithabm"
}

#terraform import aws_instance.name i-0db90d6f36219f023
#terraform import aws_s3_bucket.my_bucket s3bucketsushmithabm
#terraform plan -target=aws_s3_bucket.my_bucket
#terraform apply -target=aws_s3_bucket.my_bucket


#terraform init


#terraform import aws_instance.name i-0db90d6f36219f023


#terraform state list


#terraform state show aws_instance.name


#terraform plan