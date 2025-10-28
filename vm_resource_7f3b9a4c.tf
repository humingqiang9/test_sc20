# Terraform configuration for a virtual machine

terraform {
  required_providers {
    # Example using a common provider like AWS
    aws = {
      source  = "hashicorp/aws"
      version = "~> 5.0"
    }
  }
}

# Define a virtual machine (EC2 instance in AWS as an example)
resource "aws_instance" "example_vm" {
  ami           = "ami-0c55b159cbfafe1d0"  # Amazon Linux 2 AMI (us-east-1)
  instance_type = "t2.micro"               # Free tier eligible instance type

  # Optional: Add a name tag
  tags = {
    Name = "example-virtual-machine"
  }

  # Optional: Configure key pair for SSH access
  # key_name = "your-key-pair-name"

  # Optional: Configure security group
  # vpc_security_group_ids = ["sg-xxxxxxxxx"]
}