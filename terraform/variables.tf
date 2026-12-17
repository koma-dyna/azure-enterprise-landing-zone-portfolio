variable "location" {
  description = "Azure deployment region"
  type        = string
  default     = "northeurope"
}

variable "hub_address_space" {
  description = "Hub network address space"
  type        = string
  default     = "10.80.0.0/16"
}

variable "management_subnet" {
  description = "Management subnet address range"
  type        = string
  default     = "10.80.1.0/24"
}

variable "spokes" {
  description = "Spoke network configuration"

  type = map(object({
    address_space = string
    app_subnet    = string
    data_subnet   = string
  }))

  default = {
    dev = {
      address_space = "10.81.0.0/16"
      app_subnet    = "10.81.1.0/24"
      data_subnet   = "10.81.2.0/24"
    }
    prod = {
      address_space = "10.82.0.0/16"
      app_subnet    = "10.82.1.0/24"
      data_subnet   = "10.82.2.0/24"
    }
  }
}