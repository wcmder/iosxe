terraform {
  required_version = ">= 1.17.2"

  required_providers {
    iosxe = {
      source  = "CiscoDevNet/iosxe"
      version = ">= 1.2.0"
    }
  }
}

resource "iosxe_bgp_neighbor" "neig" {
  device                                    = var.device
  for_each                                  = var.neig == null ? {} : var.neig
  asn                                       = each.value.asn
  ip                                        = each.value.ip
  delete_mode                               = each.value.delete_mode
  version                                   = each.value.version
  shutdown                                  = each.value.shutdown
  description                               = each.value.description
  remote_as                                 = each.value.remote_as
  update_source_interface_loopback          = each.value.update_source_loopback
  password                                  = each.value.password
  password_type                             = each.value.password_type
  disable_connected_check                   = each.value.disable_connected_check
  ebgp_multihop                             = each.value.ebgp_multihop
  ebgp_multihop_max_hop                     = each.value.ebgp_multihop_max_hop
  ttl_security_hops                         = each.value.ttl_security_hops
  cluster_id                                = each.value.cluster_id
  fall_over_bfd                             = each.value.fall_over_bfd
  fall_over_bfd_check_control_plane_failure = each.value.fall_over_bfd_check_control_plane_failure
  fall_over_bfd_multi_hop                   = each.value.fall_over_bfd_multi_hop
  fall_over_bfd_single_hop                  = each.value.fall_over_bfd_single_hop
  fall_over_bfd_strict_mode                 = each.value.fall_over_bfd_strict_mode
  fall_over_default_enable                  = each.value.fall_over_default_enable
  fall_over_default_route_map               = each.value.fall_over_default_route_map
  fall_over_maximum_metric_route_map        = each.value.fall_over_maximum_metric_route_map
  local_as                                  = each.value.local_as
  local_as_dual_as                          = each.value.local_as_dual_as
  local_as_no_prepend                       = each.value.local_as_no_prepend
  local_as_replace_as                       = each.value.local_as_replace_as
  log_neighbor_changes                      = each.value.log_neighbor_changes
  timers_holdtime                           = each.value.timers_holdtime
  timers_keepalive_interval                 = each.value.timers_keepalive_interval
  timers_minimum_neighbor_hold              = each.value.timers_minimum_neighbor_hold
}
