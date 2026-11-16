
variable "holdtime" {
  type    = number
  default = 15
}

variable "timer" {
  type    = number
  default = 5
}

variable "run" {
  type    = bool
  default = true
}

variable "filter_tlv_list" {
  type    = string
  default = null
}

variable "tlv_lists" {
  type = list(object({
    name            = string
    vtp_mgmt_domain = optional(bool)
    cos             = optional(bool)
    duplex          = optional(bool)
    trust           = optional(bool)
    version         = optional(bool)
  }))
  default = null
}

variable "device" {
  description = "Device name from the IOS XE provider devices inventory; null uses the default host."
  type        = string
  default     = null
}
