
variable "eth" {
  type = map(object({
    #type                        = string
    #name                        = string
    shutdown                    = bool
    encapsulation_dot1q_vlan_id = optional(number)
    description                 = optional(string)
    bandwidth                   = optional(number)
    media_type                  = optional(string)
    speed_nonegotiate           = optional(bool)

    switchport                   = optional(bool)
    spanning_tree_link_type      = optional(string)
    spanning_tree_guard          = optional(string)
    spanning_tree_portfast_trunk = optional(bool)

    ip_proxy_arp               = optional(bool)
    ip_redirects               = optional(bool)
    ip_unreachables            = optional(bool)
    arp_timeout                = optional(number)
    load_interval              = optional(number)
    vrf_forwarding             = optional(string)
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

    ipv6_enable             = optional(bool)
    ipv6_mtu                = optional(number)
    ipv6_nd_ra_suppress_all = optional(bool)
    ipv6_addr_dhcp          = optional(bool)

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

    channel_group_mode   = optional(string)
    channel_group_number = optional(number)

    service_policy_input  = optional(string)
    service_policy_output = optional(string)
    service_instances = optional(list(object({
      id                          = number
      ethernet                    = optional(bool, true)
      encapsulation_untagged      = optional(bool)
      encapsulation_dot1q_vlan_id = optional(number)
      rewrite_pop_tags            = optional(number)
      bridge_domain_id            = optional(number)
    })))
  }))
}

variable "device" {
  description = "Device name from the IOS XE provider devices inventory; null uses the default host."
  type        = string
  default     = null
}
