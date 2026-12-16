variable "mssql_virtual_network_rules" {
  description = <<EOT
Map of mssql_virtual_network_rules, attributes below
Required:
    - name
    - server_id
    - subnet_id
Optional:
    - ignore_missing_vnet_service_endpoint
    - timeouts (block):
        - create (optional)
        - delete (optional)
        - read (optional)
        - update (optional)
EOT

  type = map(object({
    name                                 = string
    server_id                            = string
    subnet_id                            = string
    ignore_missing_vnet_service_endpoint = optional(bool)
    timeouts = optional(object({
      create = optional(string)
      delete = optional(string)
      read   = optional(string)
      update = optional(string)
    }))
  }))
  validation {
    condition = alltrue([
      for k, v in var.mssql_virtual_network_rules : (
        (length(v.name) >= 2 && length(v.name) <= 64) && (can(regex("^[A-Za-z0-9-\\._]*$", v.name))) && (!can(regex("-$", v.name))) && (!can(regex("\\.$", v.name))) && (!can(regex("^[\\._-]", v.name)))
      )
    ])
    error_message = "all of: must be between 2 and 64 characters; can only contain alphanumeric characters, underscores, periods and hyphens; cannot end with a hyphen; cannot end with a period; cannot start with a period, underscore or hyphen"
  }
  validation {
    condition = alltrue([
      for k, v in var.mssql_virtual_network_rules : (
        can(regex("^(/[^/]+/[^/]+)+$", v.subnet_id))
      )
    ])
    error_message = "must be a valid Azure resource ID"
  }
  # Note: 1 additional provider-side validator is enforced at apply time but not mirrored as validation{} blocks here (bespoke or non-mechanically-translatable).
}

