terraform {
  required_version = ">= 1.17.2"

  required_providers {
    iosxe = {
      source  = "CiscoDevNet/iosxe"
      version = ">= 1.2.0"
    }
  }
}

resource "iosxe_logging" "logging" {
  device                   = var.device
  ipv4_vrf_hosts_transport = var.ipv4_vrf_hosts_transport
  ipv4_hosts_transport     = var.ipv4_hosts_transport
  buffered_severity        = var.buffered_severity
  buffered_size            = var.buffered_size
  console_severity         = var.console_severity
  facility                 = var.facility
  file_min_size            = var.file_min_size
  file_max_size            = var.file_max_size
  file_name                = var.file_name
  file_severity            = var.file_severity
  history_severity         = var.history_severity
  history_size             = var.history_size
  monitor_severity         = var.monitor_severity
  origin_id_name           = var.origin_id_name
  origin_id_type           = var.origin_id_type
  trap                     = var.trap
  trap_severity            = var.trap_severity
  source_interface         = var.source_interface
  source_interfaces_vrf    = var.source_interfaces_vrf
}
