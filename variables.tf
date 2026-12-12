variable "community_name" {
  description = "Имя сообщества DataSphere"
  type        = string
}

variable "community_description" {
  description = "Описание сообщества DataSphere"
  type        = string
  default     = null
}

variable "community_labels" {
  description = "Метки, назначенные сообществу DataSphere"
  type        = map(string)
  default     = null
}

variable "organization_id" {
  description = "ID организации Yandex Cloud, в которой создаётся сообщество. Если не указан, используется organization_id из настроек провайдера"
  type        = string
  default     = null
}

variable "billing_account_id" {
  description = "ID платёжного аккаунта, привязанного к сообществу DataSphere. Без платёжного аккаунта проекты не могут получать юниты. Значение используется только при создании сообщества: у существующего сообщества это поле через Terraform не изменить"
  type        = string
  default     = null
}

variable "project_name" {
  description = "Имя проекта DataSphere"
  type        = string
}

variable "project_description" {
  description = "Описание проекта DataSphere"
  type        = string
  default     = null
}

variable "project_labels" {
  description = "Метки, назначенные проекту DataSphere"
  type        = map(string)
  default     = null
}

variable "project_limits" {
  description = "Лимиты проекта DataSphere"
  type = object({
    max_units_per_hour      = optional(number)
    max_units_per_execution = optional(number)
    balance                 = optional(number)
  })
  default = null
}

variable "project_settings" {
  description = "Настройки проекта DataSphere"
  type = object({
    service_account_id      = optional(string)
    subnet_id               = optional(string)
    data_proc_cluster_id    = optional(string)
    security_group_ids      = optional(set(string))
    default_folder_id       = optional(string)
    stale_exec_timeout_mode = optional(string)
  })
  default = null
}

variable "additional_projects" {
  description = "Дополнительные проекты DataSphere в том же сообществе. Ключ карты — произвольный идентификатор проекта, он же используется в выходе additional_project_ids. Основной проект настраивается переменными project_*"
  type = map(object({
    name        = string
    description = optional(string)
    labels      = optional(map(string))
    limits = optional(object({
      max_units_per_hour      = optional(number)
      max_units_per_execution = optional(number)
      balance                 = optional(number)
    }))
    settings = optional(object({
      service_account_id      = optional(string)
      subnet_id               = optional(string)
      data_proc_cluster_id    = optional(string)
      security_group_ids      = optional(set(string))
      default_folder_id       = optional(string)
      stale_exec_timeout_mode = optional(string)
    }))
    iam_bindings = optional(map(set(string)), {})
  }))
  default = {}
}

variable "community_iam_bindings" {
  description = "Карта «роль → список участников» для IAM-привязок сообщества DataSphere"
  type        = map(set(string))
  default     = {}
}

variable "project_iam_bindings" {
  description = "Карта «роль → список участников» для IAM-привязок проекта DataSphere"
  type        = map(set(string))
  default     = {}
}
