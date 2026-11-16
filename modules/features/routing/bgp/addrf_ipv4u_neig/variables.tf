variable "neig" {
  type = map(object({
    asn                         = string
    ip                          = string
    activate                    = optional(bool)
    default_originate           = optional(bool)
    default_originate_route_map = optional(string)
    delete_mode                 = optional(string)
    route_maps = optional(list(object({
      in_out         = string
      route_map_name = string
    })))
    route_reflector_client = optional(bool)
    send_community         = optional(string)
    soft_reconfiguration   = optional(string)
  }))
}

variable "device" {
  description = "Device name from the IOS XE provider devices inventory; null uses the default host."
  type        = string
  default     = null
}
