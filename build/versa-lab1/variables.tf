variable "global" {
  description = "Global settings passed through to the selected organization context."
  type        = any
}

variable "devices" {
  description = "Device inventory passed through to the selected organization context."
  type        = any
}

variable "usernames" {
  type = map(object({
    privilege           = number
    description         = optional(string)
    secret_encryption   = optional(string)
    secret              = optional(string)
    password_encryption = optional(string)
    password            = optional(string)
  }))
  sensitive = true
}

variable "iosxe_username" {
  type      = string
  sensitive = true
  default   = "admin"
}

variable "iosxe_password" {
  type      = string
  sensitive = true
}

