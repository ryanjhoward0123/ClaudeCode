variable "aws_region" {
  description = "AWS region to deploy into"
  type        = string
  default     = "us-east-1"
}

variable "project_name" {
  description = "Project name used as a prefix for all resources"
  type        = string
  default     = "myapp"
}

variable "environment" {
  description = "Deployment environment (e.g. dev, staging, prod)"
  type        = string
  default     = "dev"
}

variable "bastion_key_name" {
  description = "EC2 key pair name for SSH access to instances"
  type        = string
}

variable "admin_cidr" {
  description = "CIDR block allowed to SSH to the bastion host"
  type        = string
}
