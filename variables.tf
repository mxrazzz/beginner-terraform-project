variable "aws_region" {
  description = "The AWS region to build things in."
  type        = string
  default     = "us-east-1"
}

variable "instance_type" {
  description = "The size of the EC2 server."
  type        = string
  default     = "t3.micro"
}
