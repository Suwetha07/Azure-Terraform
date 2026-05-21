resource "azurerm_monitor_action_group" "email_ag" {
  name                = "ag-email-traffic"
  resource_group_name = var.resource_group_name
  short_name          = "trafficag"

  email_receiver {
    name          = "suwetha-email"
    email_address = var.email_id
  }
}

resource "azurerm_monitor_metric_alert" "high_cpu_alert" {
  name                = "alert-high-vmss-cpu"
  resource_group_name = var.resource_group_name
  scopes              = [var.vmss_id]

  description = "Email alert when VMSS CPU traffic increases"
  severity    = 2
  frequency   = "PT1M"
  window_size = "PT5M"

  criteria {
    metric_namespace = "Microsoft.Compute/virtualMachineScaleSets"
    metric_name      = "Percentage CPU"
    aggregation      = "Average"
    operator         = "GreaterThan"
    threshold        = 75
  }

  action {
    action_group_id = azurerm_monitor_action_group.email_ag.id
  }
}