variable "location" {
  type = string
  
}

variable "prefix" {
  type = string
}

variable "env" {
  type = string
  
}

variable "isExtraSubnetNeeded" {
    type = bool
  
}

variable "inbound_rules" {
  description = "Inbound Rules list you need to define"

  type = map(object({
    name = string
    priority = number
    access = string
    source_address_prefix = string
    destination_port_range = string
    protocol = string

  }))
  
}