
variable "acls" {
  type = map(object({
    name = string
    entries = list(object({
      sequence          = number
      remark            = optional(string)
      ace_rule_action   = optional(string)
      ace_rule_protocol = optional(string)

      source_host              = optional(string)
      source_prefix            = optional(string)
      source_prefix_mask       = optional(string)
      source_port_equal        = optional(string)
      source_port_range_from   = optional(string)
      source_port_range_to     = optional(string)
      source_port_lesser_than  = optional(string)
      source_port_greater_than = optional(string)
      source_object_group      = optional(string)
      source_any               = optional(bool)

      destination_host              = optional(string)
      destination_prefix            = optional(string)
      destination_prefix_mask       = optional(string)
      destination_port_equal        = optional(string)
      destination_port_range_from   = optional(string)
      destination_port_range_to     = optional(string)
      destination_port_lesser_than  = optional(string)
      destination_port_greater_than = optional(string)
      destination_object_group      = optional(string)
      destination_any               = optional(bool)

      precedence = optional(string)
      tos        = optional(string)
      dscp       = optional(bool)
      syn        = optional(bool)
      ack        = optional(bool)
      psh        = optional(bool)
      rst        = optional(bool)
      urg        = optional(bool)
      fin        = optional(bool)
      fragments  = optional(bool)
      log        = optional(bool)
      log_input  = optional(bool)
    }))
  }))
  default = null
}

variable "device" {
  description = "Device name from the IOS XE provider devices inventory; null uses the default host."
  type        = string
  default     = null
}
