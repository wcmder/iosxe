

variable "hosts" {
  type = map(object({
    ipv4_host = string
    vrf       = string
    transport_udp_ports = optional(list(object({
      port_number = optional(number)
    })))

    transport_tcp_ports = optional(list(object({
      port_number = optional(number)
    })))

    transport_tls_ports = optional(list(object({
      port_number = optional(number)
      profile     = optional(string)
    })))

  }))
  default = null
}

