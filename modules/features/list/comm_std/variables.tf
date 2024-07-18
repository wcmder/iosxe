
variable "lists" {
  type = map(object({
    name           = string
    deny_entries   = optional(list(string))
    permit_entries = optional(list(string))
  }))
  default = null
}
