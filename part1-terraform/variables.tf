variable "aws_region" {
  description = "AWS deployment region"
  type        = string
  default     = "ap-southeast-2"
}

variable "instance_type" {
  description = "EC2 instance type"
  type        = string
  default     = "t3.micro"
}

variable "project_name" {
  description = "Project resource naming prefix"
  type        = string
  default     = "fullstack-part1"
}

variable "repo_url" {
  description = "GitHub repository URL"
  type        = string
  default     = "https://github.com/dhirajamby/fullstack-docker-assignment.git"
}

variable "ssh_cidr" {
  description = "Public IP allowed to connect through SSH"
  type        = string
  default     = "103.211.115.178/32"
}

variable "key_name" {
  description = "Existing AWS EC2 key pair name"
  type        = string
}
