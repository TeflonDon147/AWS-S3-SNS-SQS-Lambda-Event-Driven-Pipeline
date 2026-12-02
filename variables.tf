variable "config_tags" {
  type = any
  default = {
    Team = "DevOps"
  }
}

variable "notification_email" {
  type = string
}

variable "region" {
  type = string
}