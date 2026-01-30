resource "azurerm_monitor_diagnostic_setting" "firewall" {
  name                       = "${var.prefix}-fw-diagnostics"
  target_resource_id         = azurerm_firewall.fw.id
  log_analytics_workspace_id = azurerm_log_analytics_workspace.law.id

  log {
    category = "AzureFirewallApplicationRule"
    enabled  = true
  }

  log {
    category = "AzureFirewallNetworkRule"
    enabled  = true
  }

  log {
    category = "AzureFirewallDnsProxy"
    enabled  = true
  }

  metric {
    category = "AllMetrics"
    enabled  = true
  }
}

resource "azurerm_monitor_diagnostic_setting" "hub_vnet" {
  name                       = "${var.prefix}-hub-vnet-diagnostics"
  target_resource_id         = azurerm_virtual_network.hub.id
  log_analytics_workspace_id = azurerm_log_analytics_workspace.law.id

  metric {
    category = "AllMetrics"
    enabled  = true
  }
}

resource "azurerm_monitor_diagnostic_setting" "spoke_vnet" {
  name                       = "${var.prefix}-spoke-vnet-diagnostics"
  target_resource_id         = azurerm_virtual_network.spoke.id
  log_analytics_workspace_id = azurerm_log_analytics_workspace.law.id

  metric {
    category = "AllMetrics"
    enabled  = true
  }
}
