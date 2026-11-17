terraform {
  required_version = ">= 1.17.2"

  required_providers {
    iosxe = {
      source  = "CiscoDevNet/iosxe"
      version = ">= 1.2.0"
    }
  }
}

resource "iosxe_interface_loopback" "lo" {
  device          = var.device
  for_each        = var.lo == null ? {} : var.lo
  name            = each.key
  description     = each.value.description
  shutdown        = each.value.shutdown
  ip_proxy_arp    = each.value.ip_proxy_arp
  ip_redirects    = each.value.ip_redirects
  ip_unreachables = each.value.ip_unreachables
  arp_timeout     = each.value.arp_timeout

  ipv4_address      = each.value.ipv4_addr
  ipv4_address_mask = each.value.ipv4_addr_mask

  ipv6_enable               = each.value.ipv6_enable
  ipv6_addresses            = each.value.ipv6_addr
  ipv6_mtu                  = each.value.ipv6_mtu
  ipv6_nd_ra_suppress_all   = each.value.ipv6_nd_ra_suppress_all
  ipv6_address_dhcp         = each.value.ipv6_addr_dhcp
  ipv6_link_local_addresses = each.value.ipv6_link_local_addr

  vrf_forwarding = each.value.vrf_forwarding

  ip_access_group_in         = each.value.ip_access_group_in
  ip_access_group_in_enable  = each.value.ip_access_group_in_enable
  ip_access_group_out        = each.value.ip_access_group_out
  ip_access_group_out_enable = each.value.ip_access_group_out_enable
}


output "name_id" {
  value = tomap(
    { for e in iosxe_interface_loopback.lo : replace(split("/", e.id)[2], "=", "") => e.id }
  )
}

output "name_ip_mask" {
  value = tomap(
    { for e in iosxe_interface_loopback.lo : replace(split("/", e.id)[2], "=", "") => [e.ipv4_address, e.ipv4_address_mask] }
  )
}
