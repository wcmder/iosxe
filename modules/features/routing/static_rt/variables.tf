
variable "static" {
  type = map(object({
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
}
