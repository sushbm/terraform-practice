variable "env" {
  type = list(string)
  default = [ "dev", "test", "prod" ]

  
}


resource "aws_instance" "instance" {
  ami           = "ami-01e04dba04096a3ca"
  instance_type = "t3.micro"
   #count = 2
count = length(var.env)

tags = {
  Name = var.env[count.index]
}
   
}