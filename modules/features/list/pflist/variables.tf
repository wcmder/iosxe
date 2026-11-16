
variable "lists" {
  type = map(object({
    prefix_list_description = optional(list(object({
      name        = string
      description = optional(string)
    })))
    prefixes = list(object({
      name   = string
      seq    = number
      action = optional(string)
      ip     = optional(string)
      ge     = optional(number)
      le     = optional(number)
    }))
  }))
  default = null
}

variable "device" {
  description = "Device name from the IOS XE provider devices inventory; null uses the default host."
  type        = string
  default     = null
}
