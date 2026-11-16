
variable "vrf" {
  type = map(object({
    vrf = string
    routes = list(object({
      prefix = string
      mask   = string
      next_hops = list(object({
        next_hop  = string
        global    = optional(bool)
        distance  = optional(number)
        name      = optional(string)
        permanent = optional(bool)
        tag       = optional(number)
      }))
    }))
  }))
}

variable "device" {
  description = "Device name from the IOS XE provider devices inventory; null uses the default host."
  type        = string
  default     = null
}
