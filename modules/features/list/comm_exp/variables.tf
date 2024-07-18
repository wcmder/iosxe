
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
