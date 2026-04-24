# variable "subnet_name" {
#   description = "Subnet name"
#   type        = string
# }

# variable "rg_name" {
#   description = "Resource group name"
#   type        = string
# }

# variable "vnet_name" {
#   description = "Virtual network name"
#   type        = string
# }

# variable "address_prefix" {
#   description = "Subnet CIDR"
#   type        = list(string)
# }





variable "subnet_name" {
  type = list(string)
  default = ["dev-web-subnet","dev-app-subnet"]
}

variable "rg_name" {
  type = string
}

variable "vnet_name" {
  type = string
}

variable "address_prefixes" {
  type = list(string)
  default = [ "10.10.1.0/24","10.10.2.0/24"]
}