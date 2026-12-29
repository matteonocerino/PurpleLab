variable "project_name" {
  description = "Nome breve del progetto, usato nei nomi delle risorse."
  type        = string
  default     = "purplelab"
}

variable "location" {
  description = "Regione Azure in cui creare le risorse."
  type        = string
  default     = "germanywestcentral"
}

variable "log_daily_quota_gb" {
  description = "Limite giornaliero di log in GB. 0.15 al giorno resta sotto i 5 GB gratuiti al mese."
  type        = number
  default     = 0.15
}
