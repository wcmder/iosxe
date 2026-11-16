

variable "proposals" {
  type = map(object({
    encryption_aes_cbc_128 = optional(bool)
    encryption_aes_cbc_192 = optional(bool)
    encryption_aes_cbc_256 = optional(bool)
    encryption_aes_gcm_128 = optional(bool)
    encryption_aes_gcm_256 = optional(bool)
    group_fourteen         = optional(bool) #MODP
    group_fifteen          = optional(bool) #MODP
    group_sixteen          = optional(bool) #MODP
    group_nineteen         = optional(bool) #ECP
    group_twenty           = optional(bool) #ECP
    group_twenty_one       = optional(bool) #ECP (secured)
    group_twenty_four      = optional(bool) #MODP
    integrity_sha256       = optional(bool)
    integrity_sha384       = optional(bool)
    integrity_sha512       = optional(bool)
    prf_sha256             = optional(bool)
    prf_sha384             = optional(bool)
    prf_sha512             = optional(bool)
  }))
}

variable "device" {
  description = "Device name from the IOS XE provider devices inventory; null uses the default host."
  type        = string
  default     = null
}
