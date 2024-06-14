terraform {
  required_version = "=1.7.2"

  required_providers {
    iosxe = {
      source  = "CiscoDevNet/iosxe"
      version = ">=0.5.5"
    }
  }
}

resource "iosxe_vrf" "vrf" {
  name                = var.name
  description         = var.description
  rd                  = var.rd
  address_family_ipv4 = var.addr_family_ipv4
  address_family_ipv6 = var.addr_family_ipv6
  vpn_id              = var.vpn_id

  route_target_import = var.rt_import
  route_target_export = var.rt_export

  ipv4_route_target_import           = var.ipv4_rt_import
  ipv4_route_target_export           = var.ipv4_rt_export
  ipv4_route_target_import_stitching = var.ipv4_rt_import_stitching
  ipv4_route_target_export_stitching = var.ipv4_rt_export_stitching

  ipv6_route_target_import           = var.ipv6_rt_import
  ipv6_route_target_export           = var.ipv6_rt_export
  ipv6_route_target_import_stitching = var.ipv6_rt_import_stitching
  ipv6_route_target_export_stitching = var.ipv6_rt_export_stitching
}

output "id" {
  value = iosxe_vrf.vrf.id
}
