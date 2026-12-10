resource aws_instance "my_instance" {
  ami           = "ami-0a87d67ff218f4b4e"
  instance_type = "t3.micro"
 
  user_data = <<-EOF
              #!/bin/bash
              yum install -y httpd
              systemctl start httpd
              systemctl enable httpd
              echo "Hello, World!" > /home/ec2-user/hello.txt
              EOF

  tags = {
    Name = "my-instance"
  }
}

#user data script to install httpd and create a file while launching the instance. The script is provided in the user_data argument of the aws_instance resource. The script installs the httpd package, starts the httpd service, enables it to start on boot, and creates a file named hello.txt in the /home/ec2-user directory with the content "Hello, World!".