output "vpc_id" {
  description = "VPC ID"
  value       = module.vpc.vpc_id
}

output "public_subnet_ids" {
  description = "Public subnet IDs"
  value       = module.vpc.public_subnet_ids
}

output "private_subnet_ids" {
  description = "Private subnet IDs"
  value       = module.vpc.private_subnet_ids
}

output "bastion_public_ip" {
  description = "Bastion host public IP"
  value       = module.bastion.public_ip
}

output "app_server_private_ip" {
  description = "App server private IP"
  value       = module.app_server.private_ip
}

output "artifacts_bucket_name" {
  description = "S3 artifacts bucket name"
  value       = module.artifacts_bucket.bucket_id
}

output "artifacts_bucket_arn" {
  description = "S3 artifacts bucket ARN"
  value       = module.artifacts_bucket.bucket_arn
}
