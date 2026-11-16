
variable "as_paths" {
  type = map(object({
    name = number
    entries = list(object({
      action = string
      regex  = optional(string)
    }))
  }))
  default = null
}

variable "device" {
  description = "Device name from the IOS XE provider devices inventory; null uses the default host."
  type        = string
  default     = null
}
