
variable "rg_name" {
  type = string
}

variable "nic_id" {
  type = list(string)
}

variable "vm_size" {
  type = string
}

variable "admin_username" {
  type = string
}

variable "admin_password" {
  type = string
}
variable "vm_name" {
  type = list(string)
}
variable "location" {
  type = string
}