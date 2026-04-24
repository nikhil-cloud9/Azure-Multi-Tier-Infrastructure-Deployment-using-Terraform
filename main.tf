

# # module "resource-group"{
# #   source = "./modules/resource-group"
# #   resource_name = "killer-iop"
# #   resource_location = "Central India"

# # }

# # module "vnet" {
# #   source        = "./modules/vnet"
# #   vnet_name     = "demo-vnet"
# #   location      = module.resource_group.location
# #   name       = module.resource_group.resource
# #   address_space = ["10.10.0.0/16"]
# # }

# # module "subnet" {
# #   source         = "./modules/subnet"
# #   subnet_name    = "demo-subnet"
# #   rg_name        = data.azurerm_resource_group.lion.name
# #   vnet_name      = data.azurerm_virtual_network.vnet.name
# #   address_prefix = ["10.0.1.0/24"]
# # }

module "route_table" {
  source           = "./modules/route-table"
  route_table_name = "demo-rt"
  route_name       = "internet-route"
  location         = module.resource-group.rg_location
  resource_name    = module.resource-group.rg_name
  address_prefix   = "0.0.0.0/0"
  next_hop_type    = "Internet"
  subnet_id        = module.subnet.subnet_ids[0]
}

module "nsg" {
  source    = "./modules/nsg"
  nsg_name  = ["dev-web-nsg","dev-app-nsg"]
  location  = module.resource-group.rg_location
  rg_name   = module.resource-group.rg_name
  subnet_ids = module.subnet.subnet_ids
}

# module "public_ip" {
#   source         = "./modules/public-ip"
#   public_ip_name = "vm-public-ip"
#   location       = module.resource_group.location
#   rg_name        = module.resource_group.resource
# }

module "nic" {
  source    = "./modules/nic"
  nic_name  = ["web-nic","app-nic"]
  location  = module.resource-group.rg_location
  rg_name   = module.resource-group.rg_name
  subnet_ids = module.subnet.subnet_ids

}

module "virtual_machine" {
  source         = "./modules/virtual-machine"
  vm_name        = ["dev-vm","app-vm"]
  rg_name        = module.resource-group.rg_name
  location       = module.resource-group.rg_location
  nic_id         = module.nic.nic_id
  vm_size        = "Standard_B1ms"
  admin_username = "azureuser"
  admin_password = "seven_minutes@159"
}

module "load_balancer" {
  source = "./modules/load-balancer"

  lb_name  = "demo-lb"
  location = module.resource-group.rg_location
  rg_name  = module.resource-group.rg_name
  nic_ids  = module.nic.nic_id
}
# # # module "resource_group" {
# # #   source            = "./modules/resource-group"
# # #   resource_name     = "demo-rg"
# # #   resource_location = "Central India"


# # # }
# # # module "storage_account" {
# # #   source         = "./modules/storage-account"
# # #   name           = "maxkiller456987"
# # #   location       = module.resource_group.location
# # #   resource_group = module.resource_group.resource

# # # }
# # terraform {
  
# #   required_providers {
# #     azurerm = {
# #     source = "hashicorp/azurerm"
# #   }
  
# # }
# # }
# # provider "azurerm" {
# #   features {
    
# #   }
  
# # }
# # resource "azurerm_resource_group" "rg" {
# #   name = "demo-rg"
# #   location = "Central India"
  
# # }
# # terraform {
# #   required_providers {
# #     azurerm = {
# #       source = "hashicorp/azurerm"
# #     }
# #   }
# # }
# # provider "azurerm" {
# #   features {
    
# #   }
  
# # }
# # resource "azurerm_resource_group" "demo" {
# #   name = "demo-rg-rule"
# #   location = "east US"

# #   tags = {

# #     env = "dev"
    
# #   }
# #   lifecycle {
# #     create_before_destroy = true
# #   }

  
# # }




# # data "azurerm_resource_group" "mail" {
# #   name = "demo-rg"
# #   location = "east Us"
# # }










# # module "resource-group" {
# #   source = "./module/resource-group"
# #   name = "klassic-iop"
# #   location = "east US"

# # }


# # module "resource-group" {
# #   source = "./modules/resource-group"
# #   name = "mike-iop"
# #   location = "east Us"
# # }


  

# # data "azurerm_resource_group" "lion" {
# #   name = "mike-iop"
  
# # }
# # module "vnet" {
# #   source        = "./modules/vnet"
# #   vnet_name     = "demo-vnet"
# #   vnet_location = data.azurerm_resource_group.rg.location
# #   resource_name = data.azurerm_resource_group.rg.name
# #   address_space = ["10.10.0.0/16"]
# # }
# # resource "azurerm_resource_group" "lion" {
# #   name = "mike-iop"
# #   location = "east Us"
  
# # }
# # data "azurerm_virtual_network" "vnet" {
# #   name = "demo-vnet"
# #   resource_group_name = data.azurerm_resource_group.lion.name
# # }
# # data "azurerm_resource_group" "lion" {
# #   name = "mike-iop"
# # }
# # data "azurerm_virtual_network" "plank" {
# #   name = "mike-iop"
# #   resource_group_name = data.azurerm_resource_group.lion.name
# # }
# # resource "azurerm_subnet" "yacht" {
# #   name = "demo-subnet"
# #   resource_group_name = data.azurerm_resource_group.lion.name
# #   virtual_network_name = data.azurerm_virtual_network.vnet.name
# #   address_prefixes = ["10.10.1.0/24"]
# # }
# # resource "azurerm_subnet" "yacht" {
# #   name = "king-subnet"
# #   resource_group_name = data.azurerm_resource_group.rg.name
# #   virtual_network_name = data.azurerm_virtual_network.vnet.name
# #   address_prefixes = ["10.10.1.0/24"]
# # }


# data "azurerm_resource_group" "rg" {
#   name = "king"
# }
# data "azurerm_virtual_network" "vnet" {
#   name = "king-vm"
#   resource_group_name = data.azurerm_resource_group.rg.name
# }
# # resource "azurerm_subnet" "yacht" {
# #   name = "demo-subnet"
# #   resource_group_name = data.azurerm_resource_group.rg.name
# #   virtual_network_name = data.azurerm_virtual_network.vnet.name
# #   address_prefixes = ["10.10.1.0/24"]
# # }
# # data "azurerm_route_table" "rt" {
# #   name = "demo-rt"
# #   resource_group_name = data.azurerm_resource_group.rg.name

# # }
# data "azurerm_network_interface" "nic" {
#   name = "vm-nic"
#   resource_group_name = data.azurerm_resource_group.rg.name
  
# }
# # data "azurerm_network_security_group" "nsg" {
# #   name = "demo-nsg"
# #   resource_group_name = data.azurerm_resource_group.rg.name
# # }




# data "azurerm_subnet" "yacht" {
#   name = "king-subnet"
#   resource_group_name = "king"
#   virtual_network_name = "king-vm"
# }
# # data "azuerm_network_interface" "nic" {
# #   name = "vm-nic"
# #   resource_group_name = data.azurerm_resource_group.rg.name
# # }
# data "azurerm_network_security_group" "nsg" {
# name = "demo-nsg"
# resource_group_name = data.azurerm_resource_group.rg.name
# }
module "resource-group" {
  source = "./modules/resource-group"
  rg_name = "dev-team"
  rg_location = "east US"
  
}
module "vnet" {
  source = "./modules/vnet"
  vnet_name = "dev-vnet"
  vnet_location = "Central India"
  resource_name = module.resource-group.rg_name
  address_space = ["10.10.0.0/16"]

}
module "subnet" {
  source = "./modules/subnet"
  rg_name = module.resource-group.rg_name
  vnet_name = module.vnet.vnet_name
}