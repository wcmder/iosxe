variable "context" {
  type = object({
    global = object({
      vrf_ulay = string
      vrf_prod = string
    })
    device = map(object({
      host     = string
      hostname = string
      static_routes = optional(map(object({
        prefix    = string
        mask      = string
        next_hop  = string
        global    = optional(bool)
        distance  = optional(number)
        name      = optional(string)
        permanent = optional(bool)
        tag       = optional(number)
      })))
      static_routes_vrf = optional(map(object({
        vrf = string
        routes = list(object({
          prefix    = string
          mask      = string
          next_hop  = string
          global    = optional(bool)
          distance  = optional(number)
          name      = optional(string)
          permanent = optional(bool)
          tag       = optional(number)
        }))
      })))
      interfaces = map(object({
        vrf  = optional(string)
        des  = string
        ip   = string
        mask = string
      }))
    }))
  })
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

