

variable "profiles" {
  type = map(object({
    ipsec_ts_set  = optional(list(string))
    ikev2_profile = string
  }))
}
