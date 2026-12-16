terraform {
  required_version = ">= 1.17.2"

  required_providers {
    iosxe = {
      source  = "CiscoDevNet/iosxe"
      version = ">= 1.3.0"
    }
  }
}

resource "iosxe_interface_bdi" "bdi" {
  device   = var.device
  for_each = var.bdi == null ? {} : var.bdi
  name     = each.key

  delete_mode          = each.value.delete_mode
  ip_mtu               = each.value.ip_mtu
  mac_address          = each.value.mac_address
  zone_member_security = each.value.zone_member_security
}

output "name_id" {
  value = tomap(
    { for name, interface in iosxe_interface_bdi.bdi : name => interface.id }
  )
}

output "name_ip_mask" {
  value = tomap(
    { for name, interface in iosxe_yang.ipv4 : name => [interface.attributes.address, interface.attributes.mask] }
  )
}
