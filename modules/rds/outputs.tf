# RDS endpoint in host:port format
output "db_endpoint" {
  description = "RDS endpoint in host:port format"
  value       = aws_db_instance.main.endpoint
}

# RDS hostname used by the application
output "db_address" {
  description = "Hostname of the RDS database"
  value       = aws_db_instance.main.address
}

# RDS port used by the application
output "db_port" {
  description = "Port of the RDS database"
  value       = aws_db_instance.main.port
}

# PostgreSQL database name used by the application
output "db_name" {
  description = "Name of the PostgreSQL database"
  value       = aws_db_instance.main.db_name
}

# PostgreSQL master username used by the application
output "db_username" {
  description = "Master username of the PostgreSQL database"
  value       = aws_db_instance.main.username
}

# Secrets Manager secret ARN containing the master password
output "master_user_secret_arn" {
  description = "ARN of the Secrets Manager secret containing the RDS master password"
  value       = aws_db_instance.main.master_user_secret[0].secret_arn
}