

variable "profiles" {
  type = map(object({
    delete_mode = optional(string)
    description = optional(string)

    auth_local_pre_share    = optional(bool)
    auth_remote_pre_share   = optional(bool)
    config_exchange_request = optional(bool)
    ivrf                    = optional(string)
    keyring_local           = optional(string)
    match_addr_local_ip     = optional(string)
    match_fvrf              = optional(string)
    match_fvrf_any          = optional(bool)

    match_id_remote_ipv4_ips = optional(list(object({
      address = string
      mask    = string
    })))
    match_id_remote_ipv6_ips = optional(list(string))
    match_id_remote_keys     = optional(list(string))
    match_inbound_only       = optional(bool)
  }))
}

variable "device" {
  description = "Device name from the IOS XE provider devices inventory; null uses the default host."
  type        = string
  default     = null
}
