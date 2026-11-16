

variable "profiles" {
  type = map(object({
    ipsec_ts_set  = optional(list(string))
    ikev2_profile = string
  }))
}

variable "device" {
  description = "Device name from the IOS XE provider devices inventory; null uses the default host."
  type        = string
  default     = null
}
