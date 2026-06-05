variable "application_name" {
  type = string
}

variable "environment_name" {
  type = string
}

variable "primary_location" {
  type = string
}

variable "base_address_space" {
  type = string
}

variable "admin_password" {
  type      = string
  sensitive = true
}

variable "storage_account_name" {
  type = string
}
