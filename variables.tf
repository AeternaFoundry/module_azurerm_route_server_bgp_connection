variable "route_server_bgp_connections" {
  description = <<EOT
Map of route_server_bgp_connections, attributes below
Required:
    - name
    - peer_asn
    - peer_ip
    - route_server_id
Optional:
    - timeouts (block):
        - create (optional)
        - delete (optional)
        - read (optional)
EOT

  type = map(object({
    name            = string
    peer_asn        = number
    peer_ip         = string
    route_server_id = string
    timeouts = optional(object({
      create = optional(string)
      delete = optional(string)
      read   = optional(string)
    }))
  }))
  validation {
    condition = alltrue([
      for k, v in var.route_server_bgp_connections : (
        length(v.name) > 0
      )
    ])
    error_message = "must not be empty"
  }
  validation {
    condition = alltrue([
      for k, v in var.route_server_bgp_connections : (
        can(regex("^(/[^/]+/[^/]+)+$", v.route_server_id))
      )
    ])
    error_message = "must be a valid Azure resource ID"
  }
  validation {
    condition = alltrue([
      for k, v in var.route_server_bgp_connections : (
        v.peer_asn >= 0
      )
    ])
    error_message = "must be at least 0"
  }
  # Note: 1 additional provider-side validator is enforced at apply time but not mirrored as validation{} blocks here (bespoke or non-mechanically-translatable).
}

