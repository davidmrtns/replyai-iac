output "address" {
  description = "RDS hostname"
  value       = aws_db_instance.postgres.address
}

output "endpoint" {
  description = "RDS hostname and port"
  value       = aws_db_instance.postgres.endpoint
}

output "port" {
  description = "RDS port"
  value       = aws_db_instance.postgres.port
}

output "username" {
  description = "RDS master username"
  value       = aws_db_instance.postgres.username
}
