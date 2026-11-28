variable "project_name" {
  type        = string
  description = "Project name used in resource names"
}

variable "private_subnet_ids" {
  type        = list(string)
  description = "Private subnet IDs for the RDS subnet group"
}

variable "security_group_id" {
  type        = string
  description = "Security group attached to the RDS instance"
}

variable "engine_version" {
  type        = string
  default     = "16"
  description = "PostgreSQL major version"
}

variable "instance_class" {
  type        = string
  default     = "db.t3.micro"
  description = "RDS instance class"
}

variable "allocated_storage" {
  type        = number
  default     = 20
  description = "Initial storage in GiB"
}

variable "max_allocated_storage" {
  type        = number
  default     = 100
  description = "Maximum autoscaled storage in GiB"
}

variable "master_username" {
  type        = string
  default     = "postgres"
  description = "RDS master username"
}

variable "master_password" {
  type        = string
  sensitive   = true
  description = "RDS master password"
}

variable "multi_az" {
  type        = bool
  default     = false
  description = "Whether to deploy a standby in another availability zone"
}

variable "backup_retention_period" {
  type        = number
  default     = 7
  description = "Number of days to retain automated backups"
}

variable "deletion_protection" {
  type        = bool
  default     = false
  description = "Prevent accidental RDS deletion"
}

variable "apply_immediately" {
  type        = bool
  default     = false
  description = "Apply modifications immediately"
}

variable "skip_final_snapshot" {
  type        = bool
  default     = true
  description = "Skip the final snapshot when destroying the instance"
}

variable "tags" {
  type        = map(string)
  default     = {}
  description = "Tags applied to RDS resources"
}
