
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
