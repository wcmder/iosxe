

variable "pad" {
  type    = bool
  default = false
}

variable "password_encryption" {
  type    = bool
  default = true
}

variable "password_recovery" {
  type    = bool
  default = true
}

variable "timestamps" {
  type    = bool
  default = true
}

variable "timestamps_debug" {
  type    = bool
  default = true
}

variable "timestamps_debug_datetime" {
  type    = bool
  default = true
}

variable "timestamps_debug_datetime_msec" {
  type    = bool
  default = false
}

variable "timestamps_debug_datetime_localtime" {
  type    = bool
  default = true
}

variable "timestamps_debug_datetime_show_timezone" {
  type    = bool
  default = true
}

variable "timestamps_debug_datetime_year" {
  type    = bool
  default = true
}

variable "timestamps_debug_uptime" {
  type    = bool
  default = false
}

variable "timestamps_log" {
  type    = bool
  default = true
}

variable "timestamps_log_datetime" {
  type    = bool
  default = true
}

variable "timestamps_log_datetime_msec" {
  type    = bool
  default = false
}

variable "timestamps_log_datetime_localtime" {
  type    = bool
  default = true
}

variable "timestamps_log_datetime_show_timezone" {
  type    = bool
  default = true
}

variable "timestamps_log_datetime_year" {
  type    = bool
  default = true
}

variable "timestamps_log_uptime" {
  type    = bool
  default = false
}

variable "dhcp" {
  type    = bool
  default = false
}

variable "tcp_keepalives_in" {
  type    = bool
  default = false
}

variable "tcp_keepalives_out" {
  type    = bool
  default = false
}

variable "compress_config" {
  type    = bool
  default = false
}

variable "sequence_numbers" {
  type    = bool
  default = true
}

variable "call_home" {
  type    = bool
  default = false
}

variable "device" {
  description = "Device name from the IOS XE provider devices inventory; null uses the default host."
  type        = string
  default     = null
}
