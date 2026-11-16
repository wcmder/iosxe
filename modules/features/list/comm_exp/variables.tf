
variable "lists" {
  type = map(object({
    name = string
    entries = list(object({
      action = string
      regex  = string
    }))
  }))
  default = null
}

variable "device" {
  description = "Device name from the IOS XE provider devices inventory; null uses the default host."
  type        = string
  default     = null
}
