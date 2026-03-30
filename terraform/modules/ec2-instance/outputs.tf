output "instance_id" {
  description = "ID of the EC2 instance"
  value       = aws_instance.this.id
}

output "private_ip" {
  description = "Private IP address of the instance"
  value       = aws_instance.this.private_ip
}

output "public_ip" {
  description = "Public Elastic IP (if enabled)"
  value       = var.associate_public_ip ? aws_eip.this[0].public_ip : null
}

output "security_group_id" {
  description = "ID of the instance security group"
  value       = aws_security_group.this.id
}
