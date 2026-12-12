output "community_id" {
  description = "ID сообщества DataSphere"
  value       = yandex_datasphere_community.this.id
}

output "project_id" {
  description = "ID основного проекта DataSphere"
  value       = yandex_datasphere_project.this.id
}

output "additional_project_ids" {
  description = "ID дополнительных проектов DataSphere, ключ — идентификатор проекта"
  value       = { for key, project in yandex_datasphere_project.additional : key => project.id }
}
