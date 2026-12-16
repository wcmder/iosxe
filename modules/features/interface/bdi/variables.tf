variable "bdi" {
  description = "BDI interfaces keyed by numeric interface name, for example 20 for BDI20."
  type = map(object({
    delete_mode                 = optional(string)
    ip_mtu                      = optional(number)
    encapsulation_dot1q_vlan_id = optional(number)
    ipv4_addr                   = optional(string)
    ipv4_addr_mask              = optional(string)
    vrf_forwarding              = optional(string)
    mac_address                 = optional(string)
    zone_member_security        = optional(string)
  }))
  default = {}

  validation {
    condition = alltrue([
      for interface in(var.bdi == null ? {} : var.bdi) :
      (interface.ipv4_addr == null) == (interface.ipv4_addr_mask == null)
    ])
    error_message = "Provide both ipv4_addr and ipv4_addr_mask, or omit both."
  }
}

variable "device" {
  description = "Device name from the IOS XE provider devices inventory; null uses the default host."
  type        = string
  default     = null
}
