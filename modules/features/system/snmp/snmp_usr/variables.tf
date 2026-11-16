
variable "usrs" {
  type = map(object({
    username                    = string
    grpname                     = string
    v3_auth_algorithm           = optional(string)
    v3_auth_password            = string
    v3_auth_priv_aes_algorithm  = optional(string)
    v3_auth_priv_aes_password   = optional(string)
    v3_auth_access_acl_name     = optional(string)
    v3_auth_access_ipv6_acl     = optional(string)
    v3_auth_access_standard_acl = optional(number)
  }))
}
