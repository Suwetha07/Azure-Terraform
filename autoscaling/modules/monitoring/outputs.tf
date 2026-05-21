output "action_group_name" {
  value = azurerm_monitor_action_group.email_ag.name
}

output "alert_name" {
  value = azurerm_monitor_metric_alert.high_cpu_alert.name
}