output "resource_group_name" {
  value = module.resource_group.resource_group_name
}

output "vnet_id" {
  value = module.network.vnet_id
}

output "subnet_id" {
  value = module.network.subnet_id
}

output "load_balancer_public_ip" {
  value = module.load_balancer.public_ip_address
}

output "vmss_id" {
  value = module.vmss.vmss_id
}

output "servicebus_topic" {
  value = module.servicebus.topic_name
}