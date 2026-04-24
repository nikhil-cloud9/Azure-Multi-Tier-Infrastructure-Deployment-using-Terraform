
variable "nsg_name" {
  type = list(string)
}

# variable "rule_name" {
#   type = string
# }

variable "location" {
  type = string
}

variable "rg_name" {
  type = string
}

variable "subnet_ids" {
  type = list(string)
}
