variable "environment" {
  type = string
}

variable "location" {
  type = string
}

variable "address_space" {
  type = string
}

variable "app_subnet" {
  type = string
}

variable "data_subnet" {
  type = string
}

variable "tags" {
  type = map(string)
}