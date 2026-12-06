variable "global" {
  description = "Global settings supplied directly to the deployment stack."
  type        = any
}

variable "devices" {
  description = "Device inventory supplied directly to the deployment stack."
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


variable "save_config" {
  description = "Save running configuration to startup configuration after every normal apply."
  type        = bool
  default     = true
  nullable    = false
}
