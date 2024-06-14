

variable "name" {
  type = string
}


variable "description" {
  type    = string
  default = null
}

variable "rd" {
  type    = string
  default = null
}

variable "addr_family_ipv4" {
  type    = bool
  default = true
}

variable "addr_family_ipv6" {
  type    = bool
  default = true
}

variable "vpn_id" {
  type    = string
  default = null
}

variable "rt_import" {
  type = list(object({
    value     = string
    stitching = optional(bool)
  }))
  default = null
}

variable "rt_export" {
  type = list(object({
    value     = string
    stitching = optional(bool)
  }))
  default = null
}

variable "ipv4_rt_import" {
  type = list(object({
    value = string
  }))
  default = null
}

variable "ipv4_rt_export" {
  type = list(object({
    value = string
  }))
  default = null
}

variable "ipv4_rt_import_stitching" {
  type = list(object({
    value     = string
    stitching = optional(bool)
  }))
  default = null
}

variable "ipv4_rt_export_stitching" {
  type = list(object({
    value     = string
    stitching = optional(bool)
  }))
  default = null
}

variable "ipv6_rt_import" {
  type = list(object({
    value = string
  }))
  default = null
}

variable "ipv6_rt_export" {
  type = list(object({
    value = string
  }))
  default = null
}

variable "ipv6_rt_import_stitching" {
  type = list(object({
    value     = string
    stitching = optional(bool)
  }))
  default = null
}

variable "ipv6_rt_export_stitching" {
  type = list(object({
    value     = string
    stitching = optional(bool)
  }))
  default = null
}
