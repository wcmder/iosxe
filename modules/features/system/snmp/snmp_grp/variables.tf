variable "grps" {
  type = map(object({
    name = string
    v3_security = list(object({
      security_level      = string
      access_acl_name     = optional(string)
      access_ipv6_acl     = optional(string)
      access_standard_acl = optional(number)
      context_node        = optional(string)
      match_node          = optional(string)
      notify_node         = optional(string)
      read_node           = optional(string)
      write_node          = optional(string)
    }))
  }))
  default = null
}
