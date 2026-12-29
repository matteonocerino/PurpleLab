variable "project_name" {
  description = "Nome breve del progetto, usato nei nomi delle risorse."
  type        = string
}

variable "resource_group_name" {
  description = "Resource group in cui creare le risorse."
  type        = string
}

variable "location" {
  description = "Regione Azure."
  type        = string
}

variable "daily_quota_gb" {
  description = "Limite giornaliero di log in GB."
  type        = number
}

variable "tags" {
  description = "Tag applicati alle risorse."
  type        = map(string)
}
