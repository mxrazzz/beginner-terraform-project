# This block tells Terraform we're using the "aws" provider
provider "aws" {
  region = "us-east-1"
}

# This tells Terraform what version of the provider to use.
# It's good practice for keeping your code stable.
terraform {
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 5.0"
    }
  }
}

# This "data" block *looks up* information.
# We're asking AWS to find  the latest Amazon Linux 2 AMI.
data "aws_ami" "amazon_linux" {
  most_recent = true
  owners      = ["amazon"]

  filter {
    name   = "name"
    values = ["amzn2-ami-hvm-*-x86_64-gp2"]
  }
}

# This is the "blueprint" for our Linux server- tells terraform to create the object
# in this case, it will make a ec2 server instance ("aws instance") called "my_linux_server"
resource "aws_instance" "my_linux_server" {

  # We look up the AMI ID from the "data" block above.
  ami = data.aws_ami.amazon_linux.id

  # We use the variable we defined in variables.tf!
  instance_type = var.instance_type

  tags = {
    Name        = "My-Terraform-Server"
    Environment = "Dev"
  }
}
