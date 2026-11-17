terraform {
  required_version = ">= 1.17.2"

  required_providers {
    iosxe = {
      source  = "CiscoDevNet/iosxe"
      version = ">= 1.2.0"
    }
  }
}

resource "iosxe_vrf" "vrf" {
  device              = var.device
  for_each            = var.vrf == null ? {} : var.vrf
  name                = each.value.name
  description         = each.value.description
  rd                  = each.value.rd
  address_family_ipv4 = each.value.addr_family_ipv4
  address_family_ipv6 = each.value.addr_family_ipv6
  vpn_id              = each.value.vpn_id

  route_target_import = each.value.rt_import
  route_target_export = each.value.rt_export

  ipv4_route_target_import           = each.value.ipv4_rt_import
  ipv4_route_target_export           = each.value.ipv4_rt_export
  ipv4_route_target_import_stitching = each.value.ipv4_rt_import_stitching
  ipv4_route_target_export_stitching = each.value.ipv4_rt_export_stitching

  ipv6_route_target_import           = each.value.ipv6_rt_import
  ipv6_route_target_export           = each.value.ipv6_rt_export
  ipv6_route_target_import_stitching = each.value.ipv6_rt_import_stitching
  ipv6_route_target_export_stitching = each.value.ipv6_rt_export_stitching
}


output "name_id" {
  value = tomap(
    { for e in iosxe_vrf.vrf : split("=", e.id)[1] => e.id }
  )
}
