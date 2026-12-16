variable "private_dns_resolver_outbound_endpoint_lookup" {
  description = <<EOT
Map of private_dns_resolver_outbound_endpoint_lookup, attributes below
Required:
    - name
    - private_dns_resolver_id
Optional:
    - timeouts (block):
        - read (optional)
EOT

  type = map(object({
    name                    = string
    private_dns_resolver_id = string
    timeouts = optional(object({
      read = optional(string)
    }))
  }))
  validation {
    condition = alltrue([
      for k, v in var.private_dns_resolver_outbound_endpoint_lookup : (
        length(v.name) > 0
      )
    ])
    error_message = "must not be empty"
  }
  validation {
    condition = alltrue([
      for k, v in var.private_dns_resolver_outbound_endpoint_lookup : (
        can(regex("^(/[^/]+/[^/]+)+$", v.private_dns_resolver_id))
      )
    ])
    error_message = "must be a valid Azure resource ID"
  }
}

