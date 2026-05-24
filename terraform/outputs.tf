output "aws-region" {
  description = "AWS region being used"
  value       = var.region
}
output "environment" {
  description = "current enviornment (dev,staging, or prod)"
  value = var.environment
}
output "project_name" {
  description = "Project name"
  value       = var.project_name
}
