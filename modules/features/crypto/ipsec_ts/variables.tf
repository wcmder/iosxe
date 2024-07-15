

variable "tsets" {
  type = map(object({
    mode_tunnel = optional(bool)
    esp         = string
    esp_hmac    = string
  }))
}
