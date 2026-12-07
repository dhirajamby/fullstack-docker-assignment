variable "aws_region" {
  description = "AWS deployment region"
  type        = string
  default     = "ap-southeast-2"
}

variable "account_id" {
  description = "AWS account ID used for ECR repositories"
  type        = string
  default     = "265315779833"
}

variable "vpc_cidr" {
  description = "CIDR range for the Part 3 VPC"
  type        = string
  default     = "10.30.0.0/16"
}

variable "project_name" {
  description = "Project resource naming prefix"
  type        = string
  default     = "fullstack-part3"
}

variable "ecs_cpu" {
  description = "CPU units for ECS Fargate tasks"
  type        = string
  default     = "256"
}

variable "ecs_memory" {
  description = "Memory in MB for ECS Fargate tasks"
  type        = string
  default     = "512"
}
