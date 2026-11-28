variable "project_name" {
  type        = string
  description = "Project name used in resource names"
}

variable "vpc_cidr" {
  type        = string
  default     = "10.0.0.0/16"
  description = "CIDR block for the VPC"
}

variable "public_ingress_cidr_blocks" {
  type        = list(string)
  default     = ["0.0.0.0/0"]
  description = "CIDR blocks allowed to access the public ECS ports"
}

variable "tags" {
  type        = map(string)
  default     = {}
  description = "Tags applied to network resources"
}
