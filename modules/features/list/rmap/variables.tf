
variable "rmaps" {
  type = map(object({
    name = string
    entries = list(object({
      seq          = number
      operation    = optional(string)
      descriptions = optional(list(object({ description = string })))
      continue     = optional(bool)

      match_as_paths          = optional(list(number))
      match_local_preferences = optional(list(number))

      match_community_lists            = optional(list(string))
      match_extcommunity_lists         = optional(list(string))
      match_community_list_exact_match = optional(bool)

      match_interfaces = optional(list(string))

      match_ip_address_access_lists  = optional(list(string))
      match_ip_address_prefix_lists  = optional(list(string))
      match_ip_next_hop_access_lists = optional(list(string))
      match_ip_next_hop_prefix_lists = optional(list(string))

      match_ipv6_address_access_lists  = optional(string)
      match_ipv6_address_prefix_lists  = optional(string)
      match_ipv6_next_hop_prefix_lists = optional(string)

      match_route_type_external        = optional(bool)
      match_route_type_external_type_1 = optional(bool)
      match_route_type_external_type_2 = optional(bool)
      match_route_type_internal        = optional(bool)
      match_route_type_level_1         = optional(bool)
      match_route_type_level_2         = optional(bool)
      match_route_type_local           = optional(bool)

      match_source_protocol_bgp       = optional(list(string))
      match_source_protocol_eigrp     = optional(list(string))
      match_source_protocol_ospf      = optional(list(string))
      match_source_protocol_ospfv3    = optional(list(string))
      match_source_protocol_isis      = optional(bool)
      match_source_protocol_lisp      = optional(bool)
      match_source_protocol_rip       = optional(bool)
      match_source_protocol_static    = optional(bool)
      match_source_protocol_connected = optional(bool)

      set_as_path_prepend_as      = optional(string)
      set_as_path_prepend_last_as = optional(number)
      set_as_path_replace_any     = optional(bool)
      set_as_path_tag             = optional(bool)
      set_as_path_replace_as = optional(list(object({
        as_number = string
      })))

      set_communities                            = optional(list(string))
      set_community_list_delete                  = optional(bool)
      set_communities_additive                   = optional(bool)
      set_community_list_expanded                = optional(number)
      set_community_list_name                    = optional(string)
      set_community_list_standard                = optional(number)
      set_community_none                         = optional(bool)
      set_extcomunity_rt                         = optional(list(string))
      set_extcomunity_soo                        = optional(string)
      set_extcomunity_vpn_distinguisher          = optional(string)
      set_extcomunity_vpn_distinguisher_additive = optional(bool)

      set_global                             = optional(bool)
      set_interfaces                         = optional(list(string))
      set_default_interfaces                 = optional(list(string))
      set_ip_address                         = optional(string)
      set_ip_next_hop_address                = optional(list(string))
      set_ip_next_hop_self                   = optional(bool)
      set_ip_global_next_hop_address         = optional(list(string))
      set_ip_default_next_hop_address        = optional(list(string))
      set_ip_default_global_next_hop_address = optional(list(string))
      set_ipv6_address                       = optional(list(string))
      set_ipv6_next_hop                      = optional(list(string))
      set_ipv6_default_next_hop              = optional(list(string))
      set_ipv6_default_global_next_hop       = optional(string)

      set_level_1   = optional(bool)
      set_level_1_2 = optional(bool)
      set_level_2   = optional(bool)

      set_metric_change      = optional(string)
      set_metric_delay       = optional(string)
      set_metric_loading     = optional(number)
      set_metric_mtu         = optional(number)
      set_metric_reliability = optional(number)
      set_metric_type        = optional(string)
      set_metric_value       = optional(number)

      set_ip_qos_group     = optional(number)
      set_tag              = optional(number)
      set_weight           = optional(number)
      set_local_preference = optional(number)
      set_vrf              = optional(string)
    }))
  }))
  default = null
}

variable "device" {
  description = "Device name from the IOS XE provider devices inventory; null uses the default host."
  type        = string
  default     = null
}
