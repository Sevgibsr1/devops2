# Terraform - Infrastructure as Code
# Bu dosya cloud infrastructure'ı tanımlar
# AWS, Azure, GCP gibi cloud provider'larda kullanılır

# Provider'ı tanımla (örnek: AWS)
# Gerçek projede AWS credentials gerekir
terraform {
  required_version = ">= 1.0"
  
  required_providers {
    # AWS örneği (gerçek projede aktif edilir)
    # aws = {
    #   source  = "hashicorp/aws"
    #   version = "~> 5.0"
    # }
    
    # Local provider - test için
    local = {
      source  = "hashicorp/local"
      version = "~> 2.4"
    }
  }
}

# Local provider - örnek için
provider "local" {
  # Local provider için config gerekmez
}

# Örnek: Local file oluştur (gerçek projede EC2, S3, RDS vb. oluşturulur)
resource "local_file" "infrastructure_info" {
  content = <<-EOT
    DevOps Training Infrastructure
    ==============================
    
    Bu dosya Terraform ile oluşturuldu.
    
    Gerçek bir projede burada şunlar tanımlanır:
    - VPC (Virtual Private Cloud)
    - Subnets
    - Security Groups
    - EC2 Instances
    - Load Balancers
    - RDS Databases
    - S3 Buckets
    - IAM Roles
    
    Örnek AWS Infrastructure:
    
    # VPC
    resource "aws_vpc" "main" {
      cidr_block = "10.0.0.0/16"
      tags = {
        Name = "devops-training-vpc"
      }
    }
    
    # Subnet
    resource "aws_subnet" "public" {
      vpc_id     = aws_vpc.main.id
      cidr_block = "10.0.1.0/24"
      availability_zone = "us-east-1a"
    }
    
    # Security Group
    resource "aws_security_group" "web" {
      name        = "devops-app-sg"
      description = "Security group for DevOps app"
      vpc_id      = aws_vpc.main.id
      
      ingress {
        from_port   = 5000
        to_port     = 5000
        protocol    = "tcp"
        cidr_blocks = ["0.0.0.0/0"]
      }
      
      egress {
        from_port   = 0
        to_port     = 0
        protocol    = "-1"
        cidr_blocks = ["0.0.0.0/0"]
      }
    }
    
    # EC2 Instance
    resource "aws_instance" "app" {
      ami           = "ami-0c55b159cbfafe1f0"
      instance_type = "t2.micro"
      subnet_id     = aws_subnet.public.id
      
      user_data = <<-EOF
        #!/bin/bash
        docker run -d -p 5000:5000 devops-app:latest
      EOF
      
      tags = {
        Name = "devops-training-app"
      }
    }
  EOT
  filename = "${path.module}/infrastructure-info.txt"
}

# Output değerleri
output "infrastructure_created" {
  value = "Infrastructure başarıyla oluşturuldu!"
  description = "Infrastructure oluşturma durumu"
}

