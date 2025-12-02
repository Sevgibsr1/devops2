# Terraform Variables
# Bu dosya değişkenleri tanımlar

variable "environment" {
  description = "Environment name (dev, staging, prod)"
  type        = string
  default     = "development"
}

variable "app_name" {
  description = "Application name"
  type        = string
  default     = "devops-app"
}

variable "region" {
  description = "AWS region (gerçek projede kullanılır)"
  type        = string
  default     = "us-east-1"
}

variable "instance_type" {
  description = "EC2 instance type"
  type        = string
  default     = "t2.micro"
}

