
variable "tun" {
  type = map(object({
    #type                        = string
    #name                        = string
    delete_mode = optional(string)
    shutdown    = bool
    description = optional(string)

    ip_proxy_arp    = optional(bool)
    ip_redirects    = optional(bool)
    ip_unreachables = optional(bool)
    arp_timeout     = optional(number)
    vrf_forwarding  = optional(string)

    unnumbered = optional(string)

    ipv4_addr                  = optional(string)
    ipv4_addr_mask             = optional(string)
    ip_dhcp_relay_src_if       = optional(string)
    ip_access_group_in         = optional(string)
    ip_access_group_in_enable  = optional(bool)
    ip_access_group_out        = optional(string)
    ip_access_group_out_enable = optional(bool)

    helper_addresses = optional(list(object({
      address = string
      global  = optional(bool)
      vrf     = optional(string)
    })))

    ipv6_enable                     = optional(bool)
    ipv6_mtu                        = optional(number)
    ipv6_nd_ra_suppress_all         = optional(bool)
    ipv6_addr_dhcp                  = optional(bool)
    ipv6_address_autoconfig_default = optional(bool)

    ipv6_link_local_addr = optional(list(object({
      address    = string
      link_local = optional(bool)
    })))

    ipv6_addr = optional(list(object({
      prefix = string
      eui_64 = optional(bool)
    })))

    bfd_enable              = optional(bool)
    bfd_echo                = optional(bool)
    bfd_interval            = optional(number)
    bfd_interval_min_rx     = optional(number)
    bfd_interval_multiplier = optional(number)
    bfd_local_addr          = optional(string)
    bfd_template            = optional(string)

    crypto_ipsec_df_bit             = optional(string)
    tunnel_dest_ipv4                = optional(string)
    tunnel_src                      = optional(string)
    tunnel_vrf                      = optional(string)
    tunnel_mode_ipsec_ipv4          = optional(bool)
    tunnel_protection_ipsec_profile = optional(string)
  }))
}

variable "device" {
  description = "Device name from the IOS XE provider devices inventory; null uses the default host."
  type        = string
  default     = null
}
