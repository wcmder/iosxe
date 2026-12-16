terraform {
  required_version = ">= 1.17.2"

  required_providers {
    iosxe = {
      source  = "CiscoDevNet/iosxe"
      version = ">= 1.3.0"
    }
  }
}

resource "iosxe_interface_ethernet" "eth" {
  device          = var.device
  for_each        = var.eth == null ? {} : var.eth
  type            = regex("(\\D+)(\\d.*)", each.key)[0]
  name            = regex("(\\D+)(\\d.*)", each.key)[1]
  description     = each.value.description
  bandwidth       = each.value.bandwidth
  shutdown        = each.value.shutdown
  ip_proxy_arp    = each.value.ip_proxy_arp
  ip_redirects    = each.value.ip_redirects
  ip_unreachables = each.value.ip_unreachables
  arp_timeout     = each.value.arp_timeout
  load_interval   = each.value.load_interval

  switchport                   = each.value.switchport
  spanning_tree_link_type      = each.value.spanning_tree_link_type
  spanning_tree_guard          = each.value.spanning_tree_guard
  spanning_tree_portfast_trunk = each.value.spanning_tree_portfast_trunk

  media_type        = each.value.media_type
  speed_nonegotiate = each.value.speed_nonegotiate

  encapsulation_dot1q_vlan_id = each.value.encapsulation_dot1q_vlan_id

  ipv4_address                   = each.value.ipv4_addr
  ipv4_address_mask              = each.value.ipv4_addr_mask
  ip_dhcp_relay_source_interface = each.value.ip_dhcp_relay_src_if
  helper_addresses               = each.value.helper_addresses

  ipv6_enable               = each.value.ipv6_enable
  ipv6_addresses            = each.value.ipv6_addr
  ipv6_mtu                  = each.value.ipv6_mtu
  ipv6_nd_ra_suppress_all   = each.value.ipv6_nd_ra_suppress_all
  ipv6_address_dhcp         = each.value.ipv6_addr_dhcp
  ipv6_link_local_addresses = each.value.ipv6_link_local_addr

  vrf_forwarding = each.value.vrf_forwarding

  bfd_enable              = each.value.bfd_enable
  bfd_echo                = each.value.bfd_echo
  bfd_interval            = each.value.bfd_interval
  bfd_interval_min_rx     = each.value.bfd_interval_min_rx
  bfd_interval_multiplier = each.value.bfd_interval_multiplier
  bfd_local_address       = each.value.bfd_local_addr
  bfd_template            = each.value.bfd_template

  ip_access_group_in         = each.value.ip_access_group_in
  ip_access_group_in_enable  = each.value.ip_access_group_in_enable
  ip_access_group_out        = each.value.ip_access_group_out
  ip_access_group_out_enable = each.value.ip_access_group_out_enable

  channel_group_mode   = each.value.channel_group_mode
  channel_group_number = each.value.channel_group_number

  service_policy_input  = each.value.service_policy_input
  service_policy_output = each.value.service_policy_output
  service_instances = each.value.service_instances == null ? null : [
    for instance in each.value.service_instances : {
      id                     = instance.id
      ethernet               = instance.ethernet
      encapsulation_untagged = instance.encapsulation_untagged
    }
  ]
}


output "name_id" {
  value = tomap(
    { for e in iosxe_interface_ethernet.eth : replace(split("/", e.id)[2], "=", "") => e.id }
  )
}

output "name_ip_mask" {
  value = tomap(
    { for e in iosxe_interface_ethernet.eth : replace(split("/", e.id)[2], "=", "") => [e.ipv4_address, e.ipv4_address_mask] }
  )
}
