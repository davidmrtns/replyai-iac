variable "project_name" {
  type = string
  default = ""
  description = "The name of the project"
}

variable "cluster_name" {
  type = string
  default = ""
  description = "The name of the ECS cluster"
}

variable "aws_region" {
  type = string
  description = "The AWS region used by ECS logging"
}

variable "execution_role_arn" {
  type        = string
  description = "ARN of the ECS task execution IAM role"
}

variable "private_subnet_ids" {
  type        = list(string)
  description = "Subnets where Fargate tasks run"
}

variable "security_group_ids" {
  type        = list(string)
  description = "Security groups attached to Fargate tasks"
}

variable "assign_public_ip" {
  type        = bool
  default     = false
  description = "Whether Fargate tasks receive public IP addresses"
}

variable "log_retention_in_days" {
  type        = number
  default     = 30
  description = "CloudWatch log retention period for ECS services"
}

variable "services" {
  type = map(object({
    image          = string
    cpu            = number
    memory         = number
    desired_count  = number
    container_port = optional(number)
    environment    = optional(map(string), {})
    command        = optional(list(string))
  }))
  description = "Fargate services and their container settings"
}

variable "tags" {
  type = map(string)
  default = {}
  description = "A map of tags to assign to the ECS cluster"
}