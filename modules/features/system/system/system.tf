terraform {
  required_version = ">= 1.17.2"

  required_providers {
    iosxe = {
      source  = "CiscoDevNet/iosxe"
      version = ">= 1.2.0"
    }
  }
}

resource "iosxe_system" "system" {
  device                      = var.device
  hostname                    = var.hostname
  ip_domain_name              = var.ip_domain_name
  ip_domain_lookup            = var.ip_domain_lookup
  ip_bgp_community_new_format = var.ip_bgp_community_new_format
  ip_source_route             = var.ip_src_route
  login_delay                 = var.login_delay
  login_on_failure            = var.login_on_failure
  login_on_failure_log        = var.login_on_failure_log
  login_on_success            = var.login_on_success
  login_on_success_log        = var.login_on_success_log
  mtu                         = var.mtu

  ip_http_server                                   = var.ip_http_server
  ip_http_secure_server                            = var.ip_http_sec_server
  ip_http_tls_version                              = var.ip_http_tls_ver
  ip_http_access_class                             = var.ip_http_acc_class
  ip_http_authentication_aaa                       = var.ip_http_auth_aaa
  ip_http_authentication_local                     = var.ip_http_auth_local
  ip_http_authentication_aaa_login_authentication  = var.ip_http_auth_aaa_login_auth
  ip_http_authentication_aaa_exec_authorization    = var.ip_http_auth_aaa_exec_oauth
  ip_http_authentication_aaa_command_authorization = var.ip_http_auth_aaa_cmd_oauth
  ip_http_secure_trustpoint                        = var.ip_http_sec_tp

  ip_http_client_secure_trustpoint = var.ip_http_client_sec_tp
  ip_http_client_source_interface  = var.ip_http_client_src_if

  ip_routing                       = var.ip_routing
  ipv6_unicast_routing             = var.ipv6_unicast_routing
  ip_multicast_routing             = var.ip_multicast_routing
  ip_multicast_routing_distributed = var.ip_multicast_routing_distributed
  multicast_routing_switch         = var.multicast_routing_switch
  multicast_routing_vrfs           = var.multicast_routing_vrfs
}
