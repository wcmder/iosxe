


variable "type" {
  type = string
  # such as GigabitEthernet, TenGigabitEthernet, TwentyFiveGigE, FortyGigabitEthernet, HundredGigE
}

variable "name" {
  type = string
  # such as 1/0/1, 2, ...
}

variable "description" {
  type    = string
  default = null
}

variable "bandwidth" {
  type    = number
  default = null
}

variable "shutdown" {
  type    = bool
  default = false
}

variable "ip_proxy_arp" {
  type    = bool
  default = false
}

variable "ip_redirects" {
  type    = bool
  default = false
}

variable "ip_unreachables" {
  type    = bool
  default = false
}

variable "arp_timeout" {
  type    = number
  default = 300
}

variable "ipv4_addr" {
  type    = string
  default = null
}

variable "ipv4_addr_mask" {
  type    = string
  default = null
}

variable "ip_dhcp_relay_src_if" {
  type    = string
  default = null
}

variable "ip_access_group_in" {
  type    = string
  default = null
}

variable "ip_access_group_in_enable" {
  type    = bool
  default = null
}

variable "ip_access_group_out" {
  type    = string
  default = null
}

variable "ip_access_group_out_enable" {
  type    = bool
  default = null
}

variable "helper_addresses" {
  type = list(object({
    address = string
    global  = optional(bool)
    vrf     = optional(string)
  }))
  default = null
}

variable "ipv6_enable" {
  type    = bool
  default = false
}

variable "ipv6_mtu" {
  type    = number
  default = null
}

variable "ipv6_nd_ra_suppress_all" {
  type    = bool
  default = false
}

variable "ipv6_addr_dhcp" {
  type    = bool
  default = false
}

variable "ipv6_link_local_addr" {
  type = list(object({
    address    = string
    link_local = optional(bool)
  }))
  default = null
}

variable "ipv6_addr" {
  type = list(object({
    prefix = string
    eui_64 = optional(bool)
  }))
  default = null
}

variable "service_policy_input" {
  type    = string
  default = null
}

variable "service_policy_output" {
  type    = string
  default = null
}

variable "bfd_enable" {
  type    = bool
  default = null
}

variable "bfd_echo" {
  type    = bool
  default = null
}

variable "bfd_interval" {
  type    = number
  default = null
}

variable "bfd_interval_min_rx" {
  type    = number
  default = null
}

variable "bfd_interval_multiplier" {
  type    = number
  default = null
}

variable "bfd_local_addr" {
  type    = string
  default = null
}

variable "bfd_template" {
  type    = string
  default = null
}

variable "encapsulation_dot1q_vlan_id" {
  type    = number
  default = null
}

variable "vrf_forwarding" {
  type    = string
  default = null
}

variable "switchport" {
  type    = bool
  default = null
}

variable "spanning_tree_link_type" {
  type    = string
  default = null
}

variable "spanning_tree_guard" {
  type    = string
  default = null
}

variable "spanning_tree_portfast_trunk" {
  type    = bool
  default = false
}

variable "media_type" {
  type    = string
  default = null
}

variable "speed_nonegotiate" {
  type    = bool
  default = false
}
