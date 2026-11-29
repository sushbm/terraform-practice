#Creating Data Source for AMI

# To create a instance with the existing subnet and VPC ,so we will use the Data source to get the existing subnet and VPC ID.
data "aws_subnet_ids" "subnet_ids" {
  vpc_id = aws_vpc.custom_vpc.id
  filter {
    name   = "tag:Name"
    values = ["Public Subnet"]
  }
}

data "aws_security_group" "default" {
  name   = "default"
  vpc_id = aws_vpc.custom_vpc.id
  filter {
    name   = "tag:Name"
    values = ["default"]
  }

}
