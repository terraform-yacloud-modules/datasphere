output "community_id" {
  description = "ID сообщества DataSphere"
  value       = module.datasphere.community_id
}

output "project_id" {
  description = "ID проекта DataSphere"
  value       = module.datasphere.project_id
}

output "additional_project_ids" {
  description = "ID дополнительных проектов DataSphere"
  value       = module.datasphere.additional_project_ids
}
