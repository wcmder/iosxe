
variable "vrf" {
  type = map(object({
    name             = string
    description      = optional(string)
    rd               = optional(string)
    addr_family_ipv4 = optional(bool)
    addr_family_ipv6 = optional(bool)
    vpn_id           = optional(string)

    rt_import = optional(list(object({
      value     = string
      stitching = optional(bool)
    })))
    rt_export = optional(list(object({
      value     = string
      stitching = optional(bool)
    })))

    ipv4_rt_import = optional(list(object({
      value = string
    })))
    ipv4_rt_export = optional(list(object({
      value = string
    })))
    ipv4_rt_import_stitching = optional(list(object({
      value     = string
      stitching = optional(bool)
    })))
    ipv4_rt_export_stitching = optional(list(object({
      value     = string
      stitching = optional(bool)
    })))

    ipv6_rt_import = optional(list(object({
      value = string
    })))
    ipv6_rt_export = optional(list(object({
      value = string
    })))
    ipv6_rt_import_stitching = optional(list(object({
      value     = string
      stitching = optional(bool)
    })))
    ipv6_rt_export_stitching = optional(list(object({
      value     = string
      stitching = optional(bool)
    })))

  }))
}
