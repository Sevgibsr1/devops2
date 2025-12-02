# Terraform Outputs
# Bu dosya infrastructure'dan dönen değerleri tanımlar

output "app_url" {
  description = "Application URL"
  value       = "http://localhost:5000"  # Gerçek projede: aws_lb.main.dns_name
}

output "infrastructure_info" {
  description = "Infrastructure bilgileri"
  value       = local_file.infrastructure_info.content
}

