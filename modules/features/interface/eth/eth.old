terraform {
  required_version = "=1.7.2"

  required_providers {
    iosxe = {
      source  = "CiscoDevNet/iosxe"
      version = ">=0.5.5"
    }
  }
}

resource "iosxe_interface_ethernet" "eth" {
  type            = var.type
  name            = var.name
  description     = var.description
  bandwidth       = var.bandwidth
  shutdown        = var.shutdown
  ip_proxy_arp    = var.ip_proxy_arp
  ip_redirects    = var.ip_redirects
  ip_unreachables = var.ip_unreachables
  arp_timeout     = var.arp_timeout

  switchport                   = var.switchport
  spanning_tree_link_type      = var.spanning_tree_link_type
  spanning_tree_guard          = var.spanning_tree_guard
  spanning_tree_portfast_trunk = var.spanning_tree_portfast_trunk

  media_type        = var.media_type
  speed_nonegotiate = var.speed_nonegotiate

  encapsulation_dot1q_vlan_id = var.encapsulation_dot1q_vlan_id

  ipv4_address                   = var.ipv4_addr
  ipv4_address_mask              = var.ipv4_addr_mask
  ip_dhcp_relay_source_interface = var.ip_dhcp_relay_src_if
  helper_addresses               = var.helper_addresses

  ipv6_enable               = var.ipv6_enable
  ipv6_addresses            = var.ipv6_addr
  ipv6_mtu                  = var.ipv6_mtu
  ipv6_nd_ra_suppress_all   = var.ipv6_nd_ra_suppress_all
  ipv6_address_dhcp         = var.ipv6_addr_dhcp
  ipv6_link_local_addresses = var.ipv6_link_local_addr

  vrf_forwarding = var.vrf_forwarding

  bfd_enable              = var.bfd_enable
  bfd_echo                = var.bfd_echo
  bfd_interval            = var.bfd_interval
  bfd_interval_min_rx     = var.bfd_interval_min_rx
  bfd_interval_multiplier = var.bfd_interval_multiplier
  bfd_local_address       = var.bfd_local_addr
  bfd_template            = var.bfd_template

  ip_access_group_in         = var.ip_access_group_in
  ip_access_group_in_enable  = var.ip_access_group_in_enable
  ip_access_group_out        = var.ip_access_group_out
  ip_access_group_out_enable = var.ip_access_group_out_enable

  service_policy_input  = var.service_policy_input
  service_policy_output = var.service_policy_output
}

output "id" {
  value = iosxe_interface_ethernet.eth.id
}
