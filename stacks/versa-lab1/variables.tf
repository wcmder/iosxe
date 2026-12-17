variable "context" {
  type = object({
    global = object({
      vrf = map(object({
        name = string
        rd   = optional(string)
      }))
    })
    device = map(object({
      host     = string
      hostname = string
      bdi = optional(map(object({
        delete_mode                 = optional(string)
        ip_mtu                      = optional(number)
        encapsulation_dot1q_vlan_id = optional(number)
        ip                          = optional(string)
        mask                        = optional(string)
        vrf                         = optional(string)
        mac_address                 = optional(string)
        zone_member_security        = optional(string)
      })), {})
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
        vrf                         = optional(string)
        des                         = string
        ip                          = optional(string)
        mask                        = optional(string)
        encapsulation_dot1q_vlan_id = optional(number)
        service_instances = optional(list(object({
          id                          = number
          ethernet                    = optional(bool, true)
          encapsulation_untagged      = optional(bool)
          encapsulation_dot1q_vlan_id = optional(number)
          rewrite_pop_tags            = optional(number)
          bridge_domain_id            = optional(number)
        })))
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

