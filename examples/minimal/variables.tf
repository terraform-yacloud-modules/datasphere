variable "cloud_id" {
  description = "ID облака Yandex Cloud"
  type        = string
  default     = null
}

variable "folder_id" {
  description = "ID каталога Yandex Cloud"
  type        = string
  default     = null
}

variable "organization_id" {
  description = "ID организации Yandex Cloud"
  type        = string
  default     = null
}

variable "billing_account_id" {
  description = "ID платёжного аккаунта, привязываемого к сообществу DataSphere"
  type        = string
  default     = null
}
