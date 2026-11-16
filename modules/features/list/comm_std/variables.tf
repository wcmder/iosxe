
variable "lists" {
  type = map(object({
    name           = string
    deny_entries   = optional(list(string))
    permit_entries = optional(list(string))
  }))
  default = null
}

variable "device" {
  description = "Device name from the IOS XE provider devices inventory; null uses the default host."
  type        = string
  default     = null
}
