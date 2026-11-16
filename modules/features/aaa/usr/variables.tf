
variable "usernames" {
  type = map(object({
    privilege           = number
    description         = optional(string)
    secret_encryption   = optional(string)
    secret              = optional(string)
    password_encryption = optional(string)
    password            = optional(string)
  }))
  default = null
}

variable "device" {
  description = "Device name from the IOS XE provider devices inventory; null uses the default host."
  type        = string
  default     = null
}
