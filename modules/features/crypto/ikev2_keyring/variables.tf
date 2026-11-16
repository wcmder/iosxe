
variable "keyrings" {
  type = map(object({
    peers = optional(list(object({
      name                  = string
      description           = optional(string)
      identity_address      = optional(string)
      identity_email_domain = optional(string)
      identity_email_name   = optional(string)
      identity_fqdn_name    = optional(string)
      identity_key_id       = optional(string)

      ipv4_address = optional(string)
      ipv4_mask    = optional(string)
      ipv6_prefix  = optional(string)

      pre_shared_key            = optional(string)
      pre_shared_key_encryption = optional(string) # "0" or "6"

      pre_shared_key_local            = optional(string)
      pre_shared_key_local_encryption = optional(string) # "0" or "6"

      pre_shared_key_remote            = optional(string)
      pre_shared_key_remote_encryption = optional(string) # "0" or "6"

    })))
  }))
  default = null
}

variable "device" {
  description = "Device name from the IOS XE provider devices inventory; null uses the default host."
  type        = string
  default     = null
}
