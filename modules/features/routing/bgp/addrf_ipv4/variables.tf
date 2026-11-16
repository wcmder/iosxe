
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

variable "ipv4_unicast_aggregate_addresses" {
  type = list(object({
    ipv4_address = string
    ipv4_mask    = string
  }))
  default = null
}

variable "ipv4_unicast_networks_mask" {
  type = list(object({
    network   = string
    mask      = string
    backdoor  = optional(bool)
    route_map = optional(string)
  }))
  default = null
}

variable "ipv4_unicast_redistribute_connected" {
  type    = bool
  default = false
}

variable "ipv4_unicast_redistribute_static" {
  type    = bool
  default = false
}

variable "device" {
  description = "Device name from the IOS XE provider devices inventory; null uses the default host."
  type        = string
  default     = null
}
