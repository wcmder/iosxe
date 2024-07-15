

variable "nat_keepalive" {
  type    = number
  default = 5
}

variable "dpd" {
  type    = number
  default = 10
}

variable "dpd_retry_interval" {
  type    = number
  default = 3
}

variable "dpd_query" {
  type    = string
  default = "periodic"
}

variable "delete_mode" {
  type    = string
  default = "all"
}
