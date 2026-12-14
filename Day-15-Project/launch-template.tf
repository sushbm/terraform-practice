resource "aws_launch_template" "my_template" {

  name = "my-launch-template"

  image_id      = ami-01e91451091c0f65a
  instance_type = t3.micro
  key_name      = key

  tag_specifications {
    resource_type = "instance"

    tags = {
      Name = "Launch-Template-Instance"
    }
  }

  tags = {
    Name = "my-launch-template"
  }
}