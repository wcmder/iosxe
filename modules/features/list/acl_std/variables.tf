
variable "acls" {
  type = map(object({
    name = string
    entries = list(object({
      sequence           = number
      remark             = optional(string)
      deny_host          = optional(string)
      deny_prefix        = optional(string)
      deny_prefix_mask   = optional(string)
      deny_any           = optional(bool)
      deny_log           = optional(bool)
      permit_host        = optional(string)
      permit_prefix      = optional(string)
      permit_prefix_mask = optional(string)
      permit_any         = optional(bool)
      permit_log         = optional(bool)
    }))
  }))
  default = null
}

variable "device" {
  description = "Device name from the IOS XE provider devices inventory; null uses the default host."
  type        = string
  default     = null
}
