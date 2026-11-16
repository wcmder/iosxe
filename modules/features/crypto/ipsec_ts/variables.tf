

variable "tsets" {
  type = map(object({
    mode_tunnel = optional(bool)
    esp         = string
    esp_hmac    = string
  }))
}

variable "device" {
  description = "Device name from the IOS XE provider devices inventory; null uses the default host."
  type        = string
  default     = null
}
