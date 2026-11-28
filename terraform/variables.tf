variable "project_name" {
  type = string
  default = "replyai"
  description = "The name of the project"
}

variable "aws_region" {
  type = string
  default = "us-east-1"
  description = "The AWS region to deploy resources"
}

variable "vpc_cidr" {
  type        = string
  default     = "10.0.0.0/16"
  description = "CIDR block for the application VPC"
}

variable "ecs_execution_role_arn" {
  type        = string
  description = "ARN of the ECS task execution IAM role"
}

variable "evolution_api_image" {
  type        = string
  description = "ECR image URI for Evolution API"
}

variable "replyai_api_image" {
  type        = string
  description = "ECR image URI for ReplyAI API and worker"
}

variable "replyai_api_environment" {
  type        = map(string)
  default     = {}
  description = "Non-sensitive environment variables shared by ReplyAI API and worker"
}

variable "redis_url" {
  type        = string
  sensitive   = true
  description = "Redis connection URL"
}

variable "rds_master_username" {
  type        = string
  default     = "postgres"
  description = "RDS master username"
}

variable "rds_master_password" {
  type        = string
  sensitive   = true
  description = "RDS master password"
}

variable "tags" {
  type = map(string)
  default = {
    IAC = true
  }
  description = "A map of tags to assign to resources"
}