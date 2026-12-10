
# Key Pair

resource "aws_key_pair" "my_key" {
  key_name   = "my-key-final"
  public_key = file("C:/Terraform/terraform-practice/Terraform-final.pub")
}

# VPC

resource "aws_vpc" "my_vpc" {
  cidr_block = "10.0.0.0/16"

  tags = {
    Name = "my-vpc"
  }
}

# Subnet

resource "aws_subnet" "my_subnet" {
  vpc_id            = aws_vpc.my_vpc.id
  cidr_block        = "10.0.1.0/24"
  availability_zone = "ap-south-2a"

  tags = {
    Name = "my-subnet"
  }
}

# Second Subnet

resource "aws_subnet" "my_subnet_2" {
  vpc_id            = aws_vpc.my_vpc.id
  cidr_block        = "10.0.2.0/24"
  availability_zone = "ap-south-2b"

  tags = {
    Name = "my-subnet-2"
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

# EC2 Security Group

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

# RDS Security Group

resource "aws_security_group" "my_sg" {
  name   = "my-rds-security-group"
  vpc_id = aws_vpc.my_vpc.id

  ingress {
    from_port       = 3306
    to_port         = 3306
    protocol        = "tcp"
    security_groups = [aws_security_group.my_security_group.id]
  }

  egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }
}

# EC2 Instance

resource "aws_instance" "my_instance" {
  ami           = "ami-0a87d67ff218f4b4e"
  instance_type = "t3.micro"

  subnet_id              = aws_subnet.my_subnet.id
  vpc_security_group_ids = [aws_security_group.my_security_group.id]
  key_name               = aws_key_pair.my_key.key_name

  associate_public_ip_address = true

  tags = {
    Name = "my-instance"
  }
}

# RDS Subnet Group

# RDS Subnet Group

resource "aws_db_subnet_group" "my_subnet_group" {
  name = "my-rds-subnet-group"

  subnet_ids = [
    aws_subnet.my_subnet.id,
    aws_subnet.my_subnet_2.id
  ]

  tags = {
    Name = "my-rds-subnet-group"
  }
}

# RDS Instance

resource "aws_db_instance" "my_rds" {
  identifier           = "my-mysql-database"
  allocated_storage    = 20
  engine               = "mysql"
  engine_version       = "8.0"
  instance_class       = "db.t3.micro"
  db_name              = "my_rds_database"
  username             = "admin"
  password             = "Password12345!"
  parameter_group_name = "default.mysql8.0"

  vpc_security_group_ids = [
    aws_security_group.my_sg.id
  ]

  db_subnet_group_name = aws_db_subnet_group.my_subnet_group.name

  publicly_accessible = false
  skip_final_snapshot = true
}

# Null Resource with Triggers

resource "null_resource" "my_null" {

  triggers = {
    instance_id = aws_instance.my_instance.id
    file_hash   = filemd5("test.sql")
  }

  # SSH Connection

  connection {
    type        = "ssh"
    user        = "ec2-user"
    private_key = file("C:/Terraform/terraform-practice/Terraform-final")
    host        = aws_instance.my_instance.public_ip
  }

  # File Provisioner

  provisioner "file" {
    source      = "test.sql"
    destination = "/home/ec2-user/test.sql"
  }

  # Remote Exec Provisioner

  provisioner "remote-exec" {
    inline = [
      "echo File copied successfully",
      "sudo dnf install mariadb105 -y",
      "echo RDS endpoint: ${aws_db_instance.my_rds.address}"
    ]
  }

  depends_on = [
    aws_instance.my_instance,
    aws_db_instance.my_rds
  ]
}
