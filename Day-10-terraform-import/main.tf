resource "aws_instance" "name" {
  ami           = "ami-01e91451091c0f65a"
  instance_type = "m7i-flex.large"

  tags = {
    Name = "Jenkins"
  }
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