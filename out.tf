output "web_public_ip" {
  description = "Public IP of the Web Instance"
  value       = aws_instance.web.public_ip
}

output "db_private_ip" {
  description = "Private IP of the DB Instance"
  value       = aws_instance.db.private_ip
}

output "s3_bucket_name" {
  description = "Name of the S3 bucket"
  value       = aws_s3_bucket.web_bucket.id
}
