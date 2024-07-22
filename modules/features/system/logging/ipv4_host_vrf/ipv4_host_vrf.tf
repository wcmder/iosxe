terraform {
  #required_version = "=1.7.2"

  required_providers {
    iosxe = {
      source  = "CiscoDevNet/iosxe"
      version = ">=0.5.5"
    }
  }
}

# BUG, can't maintain state
resource "iosxe_logging_ipv4_host_vrf_transport" "logging_ipv4_host_vrf" {
  for_each            = var.hosts
  ipv4_host           = each.value.ipv4_host
  vrf                 = each.value.vrf
  transport_udp_ports = each.value.transport_udp_ports
  transport_tcp_ports = each.value.transport_tcp_ports
  transport_tls_ports = each.value.transport_tls_ports
}
