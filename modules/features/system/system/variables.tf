
variable "hostname" {
  type    = string
  default = null
}

variable "ip_bgp_community_new_format" {
  type    = bool
  default = true
}

variable "ip_domain_lookup" {
  type    = bool
  default = false
}

variable "ip_domain_name" {
  type    = string
  default = null
}

variable "ip_http_acc_class" {
  type    = number
  default = null
}

variable "ip_http_auth_aaa" {
  type    = bool
  default = null
}

variable "ip_http_auth_aaa_login_auth" {
  type    = string
  default = null
}

variable "ip_http_auth_aaa_exec_oauth" {
  type    = string
  default = null
}

variable "ip_http_auth_local" {
  type    = bool
  default = null
}

variable "ip_http_auth_aaa_cmd_oauth" {
  type = list(object({
    level = number
    name  = optional(string)
  }))
  default = null
}

variable "ip_http_client_sec_tp" {
  type    = string
  default = null
}

variable "ip_http_client_src_if" {
  type    = string
  default = null
}

variable "ip_http_sec_server" {
  type    = bool
  default = true
}

variable "ip_http_sec_tp" {
  type    = string
  default = null
}

variable "ip_http_server" {
  type    = bool
  default = false
}

variable "ip_http_tls_ver" {
  type    = string
  default = "TLSv1.2"
}

variable "ip_multicast_routing" {
  type    = bool
  default = null
}

variable "ip_multicast_routing_distributed" {
  type    = bool
  default = null
}

variable "ip_routing" {
  type    = bool
  default = true
}

variable "ip_src_route" {
  type    = bool
  default = false
}

variable "ipv6_unicast_routing" {
  type    = bool
  default = false
}

variable "login_delay" {
  type    = number
  default = null
}

variable "login_on_failure" {
  type    = bool
  default = true
}

variable "login_on_failure_log" {
  type    = bool
  default = true
}

variable "login_on_success" {
  type    = bool
  default = true
}

variable "login_on_success_log" {
  type    = bool
  default = true
}

variable "mtu" {
  type    = number
  default = null
}

variable "multicast_routing_switch" {
  type    = bool
  default = null
}

variable "multicast_routing_vrfs" {
  type = list(object({
    vrf         = string
    distributed = optional(bool)
  }))
  default = null
}

variable "device" {
  description = "Device name from the IOS XE provider devices inventory; null uses the default host."
  type        = string
  default     = null
}
