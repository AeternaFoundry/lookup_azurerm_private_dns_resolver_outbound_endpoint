data "azurerm_private_dns_resolver_outbound_endpoint" "private_dns_resolver_outbound_endpoint_lookup" {
  for_each = var.private_dns_resolver_outbound_endpoint_lookup

  name                    = each.value.name
  private_dns_resolver_id = each.value.private_dns_resolver_id

  dynamic "timeouts" {
    for_each = each.value.timeouts != null ? [each.value.timeouts] : []
    content {
      read = timeouts.value.read
    }
  }
}

