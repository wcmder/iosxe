terraform {
  required_version = ">= 1.17.2"

  required_providers {
    iosxe = {
      source  = "CiscoDevNet/iosxe"
      version = ">= 1.2.0"
    }
  }
}

resource "iosxe_interface_tunnel" "tun" {
  device      = var.device
  for_each    = var.tun == null ? {} : var.tun
  delete_mode = each.value.delete_mode

  name            = each.key
  description     = each.value.description
  shutdown        = each.value.shutdown
  ip_proxy_arp    = each.value.ip_proxy_arp
  ip_redirects    = each.value.ip_redirects
  ip_unreachables = each.value.ip_unreachables
  arp_timeout     = each.value.arp_timeout

  unnumbered = each.value.unnumbered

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

  crypto_ipsec_df_bit = each.value.crypto_ipsec_df_bit

  tunnel_vrf                      = each.value.tunnel_vrf
  ipv6_address_autoconfig_default = each.value.ipv6_address_autoconfig_default
  tunnel_destination_ipv4         = each.value.tunnel_dest_ipv4
  tunnel_source                   = each.value.tunnel_src
  tunnel_mode_ipsec_ipv4          = each.value.tunnel_mode_ipsec_ipv4
  tunnel_protection_ipsec_profile = each.value.tunnel_protection_ipsec_profile
}


output "name_id" {
  value = tomap(
    { for e in iosxe_interface_tunnel.tun : replace(split("/", e.id)[2], "=", "") => e.id }
  )
}

output "name_ip_mask" {
  value = tomap(
    { for e in iosxe_interface_tunnel.tun : replace(split("/", e.id)[2], "=", "") => [e.ipv4_address, e.ipv4_address_mask] }
  )
}
