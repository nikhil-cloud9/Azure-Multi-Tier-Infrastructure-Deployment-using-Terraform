
variable "vnet_name" {
  description = "Virtual network name"
  type        = string
}

variable "vnet_location" {
    type = string
  
}
variable "resource_name" {
    type = string
  
}

variable "address_space" {
  description = "Address space for VNET"
  type        = list(string)
}




# variable "vnet_name" {
#   type = string
# }
# variable "vnet_location" {
#   type = string
# }
# variable "resource" {
#   type = string
# }
# variable "address_space" {
#   type = list(string)
  
# }