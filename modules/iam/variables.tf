variable "service_name" {
  description = "Name of the service"
  type        = string
}

variable "environment" {
  description = "Environment name"
  type        = string
}

variable "aws_region" {
  description = "AWS region"
  type        = string
  default     = "us-east-1"
}

variable "task_role_policy_statements" {
  description = "Additional IAM policy statements for the task role"
  type        = list(any)
  default     = []
}

