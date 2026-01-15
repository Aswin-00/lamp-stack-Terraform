locals {
  config = yamldecode(file("${path.module}/.config/config.yaml"))
}


variable db_name {
  description = "Database name"
  type        = string
  default     = "config.instances.db.db_name"
}

variable db_user {
  description = "Database user"
  type        = string
  default     = "config.instances.db.db_user"
}

variable db_password {
  description = "Database password"
  type        = string
  default     = "config.instances.db.db_password"
}