module "web_server" {
    source = "./modules/ec2"

    instance_type = "t3.micro"
    ami_id        = "ami-01e04dba04096a3ca"
    insance_name    = "web-server"
  
}