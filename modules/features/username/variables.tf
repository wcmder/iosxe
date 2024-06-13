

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
  default = "7"
}

variable "password" {
  type = string
}

variable "secret_encryption" {
  type    = string
  default = "8"
}

variable "secret" {
  type = string
}
