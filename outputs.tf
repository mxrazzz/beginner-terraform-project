output "instance_public_ip" {
  description = "The public IP address of our EC2 instance."
  value       = aws_instance.my_linux_server.public_ip
}

output "instance_id" {
  description = "The ID of our EC2 instance."
  value       = aws_instance.my_linux_server.id
}

