variable "neig" {
  type = map(object({
    asn                         = string
    ip                          = string
    vrf                         = string
    delete_mode                 = optional(string)
    version                     = optional(number)
    shutdown                    = optional(bool)
    description                 = optional(string)
    remote_as                   = optional(string)
    update_source_loopback      = optional(number)
    password                    = optional(string)
    password_type               = optional(number)
    soft_reconfiguration        = optional(string)
    activate                    = optional(bool)
    disable_connected_check     = optional(bool)
    ebgp_multihop               = optional(bool)
    ebgp_multihop_max_hop       = optional(number)
    ttl_security_hops           = optional(number)
    default_originate           = optional(bool)
    default_originate_route_map = optional(string)
    ha_mode_graceful_restart    = optional(bool)
    next_hop_self               = optional(bool)
    next_hop_self_all           = optional(bool)
    cluster_id                  = optional(string)

    fall_over_bfd                             = optional(bool)
    fall_over_bfd_check_control_plane_failure = optional(bool)
    fall_over_bfd_multi_hop                   = optional(bool)
    fall_over_bfd_single_hop                  = optional(bool)
    fall_over_bfd_strict_mode                 = optional(bool)
    fall_over_default_route_map               = optional(string)
    fall_over_maximum_metric_route_map        = optional(string)

    local_as            = optional(string)
    local_as_dual_as    = optional(bool)
    local_as_no_prepend = optional(bool)
    local_as_replace_as = optional(bool)

    timers_holdtime              = optional(number)
    timers_keepalive_interval    = optional(number)
    timers_minimum_neighbor_hold = optional(number)
    advertisement_interval       = optional(number)

    route_maps = optional(list(object({
      in_out         = string
      route_map_name = string
    })))
  }))
}

variable "device" {
  description = "Device name from the IOS XE provider devices inventory; null uses the default host."
  type        = string
  default     = null
}
