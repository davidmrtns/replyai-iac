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

variable "ecs_execution_role_arn" {
  type        = string
  description = "ARN of the ECS task execution IAM role"
}

variable "private_subnet_ids" {
  type        = list(string)
  description = "Private subnet IDs for ECS tasks"
}

variable "ecs_security_group_ids" {
  type        = list(string)
  description = "Security group IDs for ECS tasks"
}

variable "evolution_api_image" {
  type        = string
  description = "ECR image URI for Evolution API"
}

variable "replyai_api_image" {
  type        = string
  description = "ECR image URI for ReplyAI API and worker"
}

variable "evolution_database_connection_uri" {
  type        = string
  sensitive   = true
  description = "Evolution API PostgreSQL connection URI"
}

variable "replyai_database_url" {
  type        = string
  sensitive   = true
  description = "ReplyAI PostgreSQL connection URL"
}

variable "redis_url" {
  type        = string
  sensitive   = true
  description = "Redis connection URL"
}

variable "tags" {
  type = map(string)
  default = {
    IAC = true
  }
  description = "A map of tags to assign to resources"
}