variable "length" {
  description = "Длина пароля"
  type        = number
  default     = 16
}

variable "special" {
  description = "Использовать спецсимволы"
  type        = bool
  default     = false
}

variable "min_upper" {
  description = "Минимум заглавных букв"
  type        = number
  default     = 1
}

variable "min_lower" {
  description = "Минимум строчных букв"
  type        = number
  default     = 1
}

variable "min_numeric" {
  description = "Минимум цифр"
  type        = number
  default     = 1
}

resource "random_password" "this" {
  length      = var.length
  special     = var.special
  min_upper   = var.min_upper
  min_lower   = var.min_lower
  min_numeric = var.min_numeric
}

output "password" {
  value     = random_password.this.result
  sensitive = true
}
