terraform {
  required_version = ">= 1.5.0"

  required_providers {
    azurerm = {
      source  = "hashicorp/azurerm"
      version = ">= 4.0.0"
    }
  }
}

provider "azurerm" {
  features {}
}

module "resource_group" {
  source = "./modules/resource-group"

  resource_group_name = var.resource_group_name
  location            = var.location
}

module "network" {
  source = "./modules/network"

  resource_group_name = module.resource_group.resource_group_name
  location            = var.location
  vnet_name           = var.vnet_name
  address_space       = var.address_space
  subnet_name         = var.subnet_name
  subnet_prefix       = var.subnet_prefix
}

module "load_balancer" {
  source = "./modules/load-balancer"

  resource_group_name = module.resource_group.resource_group_name
  location            = var.location
  lb_public_ip_name   = var.lb_public_ip_name
  load_balancer_name  = var.load_balancer_name
}

module "vmss" {
  source = "./modules/vmss"

  resource_group_name = module.resource_group.resource_group_name
  location            = var.location
  vmss_name           = var.vmss_name
  admin_username      = var.admin_username
  admin_password      = var.admin_password
  subnet_id           = module.network.subnet_id
  backend_pool_id     = module.load_balancer.backend_pool_id
}

module "autoscaling" {
  source = "./modules/autoscaling"

  resource_group_name = module.resource_group.resource_group_name
  location            = var.location
  vmss_id             = module.vmss.vmss_id
}

module "monitoring" {
  source = "./modules/monitoring"

  resource_group_name = module.resource_group.resource_group_name
  email_id            = var.email_id
  vmss_id             = module.vmss.vmss_id
}

module "servicebus" {
  source = "./modules/servicebus"

  resource_group_name       = module.resource_group.resource_group_name
  location                  = var.location
  servicebus_namespace_name = var.servicebus_namespace_name
}