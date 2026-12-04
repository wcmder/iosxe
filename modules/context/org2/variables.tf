variable "global" {
  type = object({
    vrf_ulay = string
    vrf_prod = string
  })
}

variable "devices" {
  type = map(object({
    host     = string
    hostname = string
    interfaces = map(object({
      vrf  = optional(string)
      des  = string
      ip   = string
      mask = string
    }))
  }))
}

