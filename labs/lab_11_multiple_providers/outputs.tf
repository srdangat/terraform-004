output "primary_bucket_name" {
  description = "Name of the S3 bucket in the primary region"
  value       = aws_s3_bucket.primary.id
}

output "secondary_bucket_name" {
  description = "Name of the S3 bucket in the secondary region"
  value       = aws_s3_bucket.secondary.id
}

output "primary_sns_topic_arn" {
  description = "ARN of the SNS topic in the primary region"
  value       = aws_sns_topic.primary.arn
}

output "secondary_sns_topic_arn" {
  description = "ARN of the SNS topic in the secondary region"
  value       = aws_s3_bucket.secondary.arn
}