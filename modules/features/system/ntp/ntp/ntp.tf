terraform {
  required_version = ">= 1.17.2"

  required_providers {
    iosxe = {
      source  = "CiscoDevNet/iosxe"
      version = ">= 1.2.0"
    }
  }
}

resource "iosxe_ntp" "ntp" {
  device                      = var.device
  authenticate                = var.authenticate
  logging                     = var.logging
  access_group_peer_acl       = var.peer_acl
  access_group_query_only_acl = var.query_only_acl
  access_group_serve_acl      = var.serve_acl
  access_group_serve_only_acl = var.serve_only_acl

  authentication_keys = var.authentication_keys

  master                  = var.master
  master_stratum          = var.master_stratum
  passive                 = var.passive
  update_calendar         = var.update_calendar
  source_loopback         = var.trap_source_loopback
  source_gigabit_ethernet = var.trap_source_gigabit_ethernet
  source_vlan             = var.trap_source_vlan

  servers     = var.servers
  server_vrfs = var.server_vrfs
  peers       = var.peers
  peer_vrfs   = var.peer_vrfs
}
