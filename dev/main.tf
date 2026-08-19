module "resourcegroup" {
  source = "../childmodule/azurerm_resourcegroup"

  rgnames = var.rgname
}

module "vnet" {
    depends_on = [ module.resourcegroup ]
  source = "../childmodule/azurerm_virtual network"

  vnetworks = var.vnetworks
}

module "snet" {
    depends_on = [ module.vnet ]
    source = "../childmodule/azurerm_subnet"
    subnets = var.subnets
  
}