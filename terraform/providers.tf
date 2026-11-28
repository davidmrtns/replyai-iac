terraform {
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "6.54.0"
    }
    postgresql = {
      source  = "cyrilgdn/postgresql"
      version = "~> 1.25"
    }
  }
}

provider "aws" {
  region = var.aws_region
}

provider "postgresql" {
  host            = module.rds.address
  port            = module.rds.port
  database        = "postgres"
  username        = var.rds_master_username
  password        = var.rds_master_password
  sslmode         = "require"
  connect_timeout = 15
}
