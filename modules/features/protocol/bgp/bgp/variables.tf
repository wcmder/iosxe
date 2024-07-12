
variable "asn" {
  type    = string
  default = null
}

variable "default_ipv4_unicast" {
  type    = bool
  default = true
}

variable "delete_mode" {
  type    = string
  default = "attributes"
}

variable "log_neighbor_changes" {
  type    = bool
  default = true
}

variable "router_id_loopback" {
  type    = number
  default = null
}
