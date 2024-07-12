

variable "name" {
  type = string
}

variable "privilege" {
  type = number
}

variable "description" {
  type    = string
  default = "User"
}

variable "password_encryption" {
  type    = string
  default = "0"
}

variable "password" {
  type    = string
  default = null
}

variable "secret_encryption" {
  type    = string
  default = "0"
}

variable "secret" {
  type    = string
  default = null
}
