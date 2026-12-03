resource "aws_vpc" "name" {
    cidr_block = "10.0.0.0/16"

  
}

resource "aws_subnet" "subnet" {
  vpc_id            = aws_vpc.name.id
  cidr_block        = "10.0.0.0/25"
  availability_zone = "ap-south-2a"
}

#we can use the same source in multiple inbound rules in a security group. In this example, we are allowing SSH and HTTP access from the same source IP address.

resource "aws_security_group" "sg" {
  name        = "my-security-group"
  description = "Security group with multiple inbound rules from the same source"
  vpc_id      = aws_vpc.name.id

  ingress = [
    for port in [22, 80, 443] : {
        description = "Allow HTTP port from anywhere"
      from_port   = port
      to_port     = port
      ipv6_cidr_blocks = []
      prefix_list_ids = []
      security_groups = []
      protocol    = "tcp"
      cidr_blocks = ["0.0.0.0/0"]
      self        = false
    }
  ]

  egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }
}

resource "aws_instance" "instance" {
  ami           = "ami-01e04dba04096a3ca"
  instance_type = "t3.micro"
  subnet_id     = aws_subnet.subnet.id
  vpc_security_group_ids = [aws_security_group.sg.id]
}