
module "resource_group" {
  source  = "../../child_module/Azurerm_resource_group"
  rg_name = var.rg_new
}

module "virtual_network" {
  depends_on = [module.resource_group]
  source     = "../../child_module/Azurerm_Virtual_Network"
  vnet_name  = var.vnet_dev_new
}

module "subnet" {
  depends_on = [module.virtual_network]
  source     = "../../child_module/Azurerm_subnet"
  subnets    = var.subnet_new
}