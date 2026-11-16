
variable "asn" {
  type    = string
  default = null
}

variable "af_name" {
  type    = string
  default = "unicast"
}

variable "delete_mode" {
  type    = string
  default = "all"
}

variable "vrfs" {
  type = list(object({
    name                                = string
    ipv4_unicast_advertise_l2vpn_evpn   = optional(bool)
    ipv4_unicast_redistribute_connected = optional(bool)
    ipv4_unicast_redistribute_static    = optional(bool)

    ipv4_unicast_aggregate_addresses = optional(list(object({
      ipv4_address = string
      ipv4_mask    = string
    })))

    ipv4_unicast_networks_mask = optional(list(object({
      network   = string
      mask      = string
      backdoor  = optional(bool)
      route_map = optional(string)
    })))

  }))
  default = null
}

variable "device" {
  description = "Device name from the IOS XE provider devices inventory; null uses the default host."
  type        = string
  default     = null
}
