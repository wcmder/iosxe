

variable "policies" {
  type = map(object({
    match_addr_local_ips = optional(list(string))
    match_fvrf           = optional(string)
    match_fvrf_any       = optional(bool)
    match_inbound_only   = optional(bool)
    proposals = list(object({
      proposals = string
    }))
  }))
}

variable "device" {
  description = "Device name from the IOS XE provider devices inventory; null uses the default host."
  type        = string
  default     = null
}
