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
resource "iosxe_snmp_server_user" "snmp_usr" {
  for_each                    = var.usrs
  username                    = each.value.username
  grpname                     = each.value.grpname
  v3_auth_algorithm           = each.value.v3_auth_algorithm
  v3_auth_password            = each.value.v3_auth_password
  v3_auth_priv_aes_algorithm  = each.value.v3_auth_priv_aes_algorithm
  v3_auth_priv_aes_password   = each.value.v3_auth_priv_aes_password
  v3_auth_access_acl_name     = each.value.v3_auth_access_acl_name
  v3_auth_access_ipv6_acl     = each.value.v3_auth_access_ipv6_acl
  v3_auth_access_standard_acl = each.value.v3_auth_access_standard_acl
}
