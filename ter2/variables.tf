variable "cloud_id" {
  description = "Идентификатор cloud"
  type        = string
  sensitive   = true
}

variable "folder_id" {
  description = "Идентификатор каталога"
  type        = string
  sensitive   = true
}

# Пароль для root пользоватебя бд 
module "root_pass" {
  source  = "./modules/password"
  length  = 16
  special = true
}

# Пароль для обычного пользователя бд
module "user_pass" {
  source  = "./modules/password"
  length  = 16
  special = true
}
