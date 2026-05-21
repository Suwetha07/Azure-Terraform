resource "azurerm_servicebus_namespace" "sb" {
  name                = var.servicebus_namespace_name
  location            = var.location
  resource_group_name = var.resource_group_name
  sku                 = "Standard"
}

resource "azurerm_servicebus_topic" "topic" {
  name         = "traffic-topic"
  namespace_id = azurerm_servicebus_namespace.sb.id
}

resource "azurerm_servicebus_subscription" "subscription" {
  name               = "traffic-subscription"
  topic_id           = azurerm_servicebus_topic.topic.id
  max_delivery_count = 10
}