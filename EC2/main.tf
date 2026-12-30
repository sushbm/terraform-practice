#keypair

resource "aws_key_pair" "my_key" {
  key_name   = "my-key-final"
  public_key = file("C:/Terraform/terraform-practice/Terraform-final.pub")
}

#"C:\Terraform\terraform-practice\Terraform.pub"

#change the keyname which created in the name of the keypair which is created in the aws console

#vpc

resource "aws_vpc" "my_vpc" {
  cidr_block = "10.0.0.0/16"
  tags = {
    Name = "my-vpc"
  }
}

#subnet

resource "aws_subnet" "my_subnet" {
  vpc_id            = aws_vpc.my_vpc.id
  cidr_block        = "10.0.1.0/24"
  availability_zone = "ap-south-2a"
  tags = {
    Name = "my-subnet"
  }
}

# Internet Gateway

resource "aws_internet_gateway" "my_igw" {
  vpc_id = aws_vpc.my_vpc.id

  tags = {
    Name = "my-igw"
  }
}

# Route Table

resource "aws_route_table" "my_route_table" {
  vpc_id = aws_vpc.my_vpc.id

  tags = {
    Name = "my-route-table"
  }
}

# Internet Route

resource "aws_route" "my_route" {
  route_table_id         = aws_route_table.my_route_table.id
  destination_cidr_block = "0.0.0.0/0"
  gateway_id             = aws_internet_gateway.my_igw.id
}

# Route Table Association

resource "aws_route_table_association" "my_route_table_association" {
  subnet_id      = aws_subnet.my_subnet.id
  route_table_id = aws_route_table.my_route_table.id
}

#Security Group

resource "aws_security_group" "my_security_group" {
  name        = "my-security-group"
  description = "Allow SSH"
  vpc_id      = aws_vpc.my_vpc.id

  ingress {
    from_port   = 22
    to_port     = 22
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }

  egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }

  tags = {
    Name = "my-security-group"
  }
}
#EC2 Instance

resource "aws_instance" "my_instance" {
  ami           = "ami-009aeac4df9b29506"
  instance_type = "m7i-flex.large"


  subnet_id = aws_subnet.my_subnet.id

  vpc_security_group_ids = [aws_security_group.my_security_group.id]

  key_name = aws_key_pair.my_key.key_name

  associate_public_ip_address = true

  tags = {
    Name = "my-instance"
  }
}