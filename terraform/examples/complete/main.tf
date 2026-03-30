terraform {
  required_version = ">= 1.5.0"

  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 5.0"
    }
  }
}

provider "aws" {
  region = var.aws_region
}

locals {
  common_tags = {
    Project     = var.project_name
    Environment = var.environment
    ManagedBy   = "Terraform"
  }
}

# ── VPC ───────────────────────────────────────────────────────────────────────

module "vpc" {
  source = "../../modules/vpc"

  name                 = "${var.project_name}-${var.environment}"
  cidr_block           = "10.0.0.0/16"
  availability_zones   = ["${var.aws_region}a", "${var.aws_region}b"]
  public_subnet_cidrs  = ["10.0.1.0/24", "10.0.2.0/24"]
  private_subnet_cidrs = ["10.0.11.0/24", "10.0.12.0/24"]
  enable_nat_gateway   = true

  tags = local.common_tags
}

# ── S3 Bucket (app artifacts) ─────────────────────────────────────────────────

module "artifacts_bucket" {
  source = "../../modules/s3-bucket"

  bucket_name        = "${var.project_name}-${var.environment}-artifacts"
  versioning_enabled = true

  lifecycle_rules = [
    {
      id     = "expire-old-versions"
      prefix = ""
      transitions = [
        { days = 30, storage_class = "STANDARD_IA" },
        { days = 90, storage_class = "GLACIER" }
      ]
      noncurrent_version_expiration_days = 60
    }
  ]

  tags = local.common_tags
}

# ── EC2 Bastion ───────────────────────────────────────────────────────────────

module "bastion" {
  source = "../../modules/ec2-instance"

  name      = "${var.project_name}-${var.environment}-bastion"
  vpc_id    = module.vpc.vpc_id
  subnet_id = module.vpc.public_subnet_ids[0]

  instance_type       = "t3.micro"
  key_name            = var.bastion_key_name
  associate_public_ip = true

  ingress_rules = [
    {
      from_port   = 22
      to_port     = 22
      protocol    = "tcp"
      cidr_blocks = [var.admin_cidr]
      description = "SSH from admin CIDR"
    }
  ]

  tags = local.common_tags
}

# ── EC2 App Server ────────────────────────────────────────────────────────────

module "app_server" {
  source = "../../modules/ec2-instance"

  name      = "${var.project_name}-${var.environment}-app"
  vpc_id    = module.vpc.vpc_id
  subnet_id = module.vpc.private_subnet_ids[0]

  instance_type = "t3.small"
  key_name      = var.bastion_key_name

  ingress_rules = [
    {
      from_port   = 8080
      to_port     = 8080
      protocol    = "tcp"
      cidr_blocks = [module.vpc.vpc_cidr_block]
      description = "App port from VPC"
    },
    {
      from_port   = 22
      to_port     = 22
      protocol    = "tcp"
      cidr_blocks = ["10.0.1.0/24", "10.0.2.0/24"]
      description = "SSH from public subnets (bastion)"
    }
  ]

  user_data = <<-EOF
    #!/bin/bash
    yum update -y
    yum install -y aws-cli
  EOF

  tags = local.common_tags
}
