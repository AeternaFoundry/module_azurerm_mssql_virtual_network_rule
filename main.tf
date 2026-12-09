resource "azurerm_mssql_virtual_network_rule" "mssql_virtual_network_rules" {
  for_each = var.mssql_virtual_network_rules

  name                                 = each.value.name
  server_id                            = each.value.server_id
  subnet_id                            = each.value.subnet_id
  ignore_missing_vnet_service_endpoint = each.value.ignore_missing_vnet_service_endpoint

  dynamic "timeouts" {
    for_each = each.value.timeouts != null ? [each.value.timeouts] : []
    content {
      create = timeouts.value.create
      delete = timeouts.value.delete
      read   = timeouts.value.read
      update = timeouts.value.update
    }
  }
}

