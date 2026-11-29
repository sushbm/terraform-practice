module "dev" {
    source="../Day-9-Modules"
    ami_id = "ami-01e04dba04096a3ca"
    instance_type = "t3.micro"
    instance_name = "dev-instance"
}