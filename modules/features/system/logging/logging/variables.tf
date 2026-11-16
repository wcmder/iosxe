
variable "buffered_severity" {
  type    = string
  default = null
}

variable "buffered_size" {
  type    = number
  default = null
}

variable "console_severity" {
  type    = string
  default = null
}

variable "facility" {
  type    = string
  default = null
}

variable "file_min_size" {
  type    = number
  default = null
}

variable "file_max_size" {
  type    = number
  default = null
}

variable "file_name" {
  type    = string
  default = null
}

variable "file_severity" {
  type    = string
  default = null
}

variable "history_severity" {
  type    = string
  default = null
}

variable "history_size" {
  type    = number
  default = null
}

variable "monitor_severity" {
  type    = string
  default = null
}

variable "origin_id_name" {
  type    = string
  default = null
}

variable "origin_id_type" {
  type    = string
  default = null
}

variable "trap" {
  type    = bool
  default = null
}

variable "trap_severity" {
  type    = string
  default = null
}

variable "source_interface" {
  type    = string
  default = null
}

variable "source_interfaces_vrf" {
  type = list(object({
    interface_name = string
    vrf            = string
  }))
  default = null
}




variable "ipv4_hosts_transport" {
  type = list(object({
    ipv4_host = string

    transport_udp_ports = optional(list(object({
      port_number = number
    })))

    transport_tcp_ports = optional(list(object({
      port_number = number
    })))

    transport_tls_ports = optional(list(object({
      port_number = number
      profile     = optional(string)
    })))

  }))
  default = null
}




variable "ipv4_vrf_hosts_transport" {
  type = list(object({
    ipv4_host = string
    vrf       = string
    transport_udp_ports = optional(list(object({
      port_number = number
    })))

    transport_tcp_ports = optional(list(object({
      port_number = number
    })))

    transport_tls_ports = optional(list(object({
      port_number = number
      profile     = optional(string)
    })))

  }))
  default = null
}

variable "device" {
  description = "Device name from the IOS XE provider devices inventory; null uses the default host."
  type        = string
  default     = null
}
