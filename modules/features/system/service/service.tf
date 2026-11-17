terraform {
  required_version = ">= 1.17.2"

  required_providers {
    iosxe = {
      source  = "CiscoDevNet/iosxe"
      version = ">= 1.2.0"
    }
  }
}

resource "iosxe_service" "service" {
  device                                  = var.device
  pad                                     = var.pad
  password_encryption                     = var.password_encryption
  password_recovery                       = var.password_recovery
  timestamps                              = var.timestamps
  timestamps_debug                        = var.timestamps_debug
  timestamps_debug_datetime               = var.timestamps_debug_datetime
  timestamps_debug_datetime_msec          = var.timestamps_debug_datetime_msec
  timestamps_debug_datetime_localtime     = var.timestamps_debug_datetime_localtime
  timestamps_debug_datetime_show_timezone = var.timestamps_debug_datetime_show_timezone
  timestamps_debug_datetime_year          = var.timestamps_debug_datetime_year
  timestamps_debug_uptime                 = var.timestamps_debug_uptime
  timestamps_log                          = var.timestamps_log
  timestamps_log_datetime                 = var.timestamps_log_datetime
  timestamps_log_datetime_msec            = var.timestamps_log_datetime_msec
  timestamps_log_datetime_localtime       = var.timestamps_log_datetime_localtime
  timestamps_log_datetime_show_timezone   = var.timestamps_log_datetime_show_timezone
  timestamps_log_datetime_year            = var.timestamps_log_datetime_year
  timestamps_log_uptime                   = var.timestamps_log_uptime
  dhcp                                    = var.dhcp
  tcp_keepalives_in                       = var.tcp_keepalives_in
  tcp_keepalives_out                      = var.tcp_keepalives_out
  compress_config                         = var.compress_config
  sequence_numbers                        = var.sequence_numbers
  call_home                               = var.call_home
}
