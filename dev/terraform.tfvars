rgname = {
  rg1 = {
    name     = "rg-coca"
    location = "eastus"
  }
  rg2 = {
    name     = "rg-cola"
    location = "westus"
  }
  rg2 = {
    name     = "rg-chintu"
    location = "westus"
  }
}
vnetworks = {
  vnet1 = {
    name                = "coca_vnet"
    location            = "eastus"
    resource_group_name = "rg-coca"
    address_space       = ["10.0.0.0/16"]
  }
  vnet2 = {
    name                = "cola_vnet"
    location            = "westus"
    resource_group_name = "rg-cola"
    address_space       = ["10.56.0.0/16"]
  }
}
subnets = {
  snet1 = {
    name                 = "frontendsubnet"
    virtual_network_name = "coca_vnet"
    resource_group_name  = "rg-coca"
    address_prefixes     = ["10.0.0.0/24"]
  }
  snet2 = {
    name                 = "backenedsubnet"
    virtual_network_name = "cola_vnet"
    resource_group_name  = "rg-cola"
    address_prefixes     = ["10.56.0.0/24"]
  }
}