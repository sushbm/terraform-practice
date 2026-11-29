    variable "ami_id" {
        description = "The AMI ID to use for the EC2 instance"
        type        = string
        default     = "" # Example AMI ID, replace with a valid one for your region
    
    }
    variable "instance_type" {
        description = "The instance type for the EC2 instance"
        type        = string
        default     = ""
    }

variable "instance_name" {
        description = "The name tag for the EC2 instance"
        type        = string
        default     = ""
    }
    