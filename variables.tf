variable "config_tags" {
  type = any
  default = {
    Team = "DevOps"
  }
}

variable "notification_email" {
  type = string
  default = "tonycares4uall@yahoo.com"
}

variable "region" {
  type = string
  default = "us-east-1"
}