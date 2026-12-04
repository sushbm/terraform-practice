variable "env" {
  type = list(string)
  default = [ "dev","test","prod" ]

  
}


resource "aws_instance" "instance" {
  ami           = "ami-01e04dba04096a3ca"
  instance_type = "t3.micro"
   for_each = toset(var.env)

tags = {
  Name = each.key
}
   
}