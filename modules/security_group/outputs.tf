output "security_group_id" {
  description = "ID of the created Security Group"
  value       = aws_security_group.this.id
}

output "security_group_name" {
  description = "Name of the created Security Group"
  value       = aws_security_group.this.name
}
