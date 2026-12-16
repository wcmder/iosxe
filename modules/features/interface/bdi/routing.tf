# The dedicated BDI resource does not expose VRF or IPv4 fields in provider 1.3.0.
# Manage those paths separately while keeping bdi.tf in the interface-module style.
resource "iosxe_yang" "vrf" {
  for_each = { for name, interface in(var.bdi == null ? {} : var.bdi) : name => interface if interface.vrf_forwarding != null }
  device   = var.device
  path     = "/Cisco-IOS-XE-native:native/interface/BDI[name='${each.key}']/vrf"
  attributes = {
    forwarding = each.value.vrf_forwarding
  }

  depends_on = [iosxe_interface_bdi.bdi]
}

resource "iosxe_yang" "ipv4" {
  for_each = { for name, interface in(var.bdi == null ? {} : var.bdi) : name => interface if interface.ipv4_addr != null }
  device   = var.device
  path     = "/Cisco-IOS-XE-native:native/interface/BDI[name='${each.key}']/ip/address/primary"
  attributes = {
    address = each.value.ipv4_addr
    mask    = each.value.ipv4_addr_mask
  }

  depends_on = [iosxe_interface_bdi.bdi, iosxe_yang.vrf, iosxe_yang.encapsulation]

  lifecycle {
    # A VRF change can remove IP addresses. Reapply them after that change.
    replace_triggered_by = [iosxe_yang.vrf]
  }
}


resource "iosxe_yang" "encapsulation" {
  for_each = { for name, interface in(var.bdi == null ? {} : var.bdi) : name => interface if interface.encapsulation_dot1q_vlan_id != null }
  device   = var.device
  path     = "/Cisco-IOS-XE-native:native/interface/BDI[name='${each.key}']/encapsulation/dot1Q"
  attributes = {
    vlan-id = tostring(each.value.encapsulation_dot1q_vlan_id)
  }

  depends_on = [iosxe_interface_bdi.bdi]
}
