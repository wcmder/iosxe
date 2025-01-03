
variable "authenticate" {
  type    = bool
  default = null
}

variable "logging" {
  type    = bool
  default = null
}

variable "peer_acl" {
  type    = string
  default = null
}

variable "query_only_acl" {
  type    = string
  default = null
}

variable "serve_acl" {
  type    = string
  default = null
}

variable "serve_only_acl" {
  type    = string
  default = null
}

variable "authentication_keys" {
  type = list(object({
    number          = number
    md5             = string
    hmac_sha1       = string
    hmac_sha2_256   = string
    sha1            = string
    sha2            = string
    encryption_type = number
  }))
  default = null
}

variable "master" {
  type    = bool
  default = null
}

variable "master_stratum" {
  type    = number
  default = null
}

variable "passive" {
  type    = bool
  default = false
}

variable "update_calendar" {
  type    = bool
  default = true
}

variable "trap_source_loopback" {
  type    = number
  default = null
}

variable "trap_source_gigabit_ethernet" {
  type    = string
  default = null
}

variable "trap_source_vlan" {
  type    = number
  default = null
}

variable "servers" {
  type = list(object({
    ip_address = string
    source     = string
    key        = number
    prefer     = bool
    version    = number
  }))
  default = null
}

variable "server_vrfs" {
  type = list(object({
    name = string
    servers = list(object({
      ip_address = string
      key        = number
      prefer     = bool
      version    = number
    }))
  }))
  default = null
}

variable "peers" {
  type = list(object({
    ip_address = string
    source     = string
    key        = number
    prefer     = bool
    version    = number
  }))
  default = null
}

variable "peer_vrfs" {
  type = list(object({
    name = string
    peers = list(object({
      ip_address = string
      key        = number
      prefer     = bool
      version    = number
    }))
  }))
  default = null
}
