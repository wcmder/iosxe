terraform {
  #required_version = "=1.7.2"

  required_providers {
    iosxe = {
      source  = "CiscoDevNet/iosxe"
      version = ">=0.5.5"
    }
  }
}

resource "iosxe_snmp_server_group" "snmp_grp" {
  for_each    = var.grps
  name        = each.value.name
  v3_security = each.value.v3_security
}

