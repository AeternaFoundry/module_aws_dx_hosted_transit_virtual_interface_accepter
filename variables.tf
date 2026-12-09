variable "dx_hosted_transit_virtual_interface_accepters" {
  description = <<EOT
Map of dx_hosted_transit_virtual_interface_accepters, attributes below
Required:
    - dx_gateway_id
    - virtual_interface_id
Optional:
    - prefix_pool_allocated_count_ipv4
    - prefix_pool_allocated_count_ipv6
    - region
    - tags
    - tags_all
    - timeouts (block):
        - create (optional)
        - delete (optional)
EOT

  type = map(object({
    dx_gateway_id                    = string
    virtual_interface_id             = string
    prefix_pool_allocated_count_ipv4 = optional(number)
    prefix_pool_allocated_count_ipv6 = optional(number)
    region                           = optional(string)
    tags                             = optional(map(string))
    tags_all                         = optional(map(string))
    timeouts = optional(object({
      create = optional(string)
      delete = optional(string)
    }))
  }))
  validation {
    condition = alltrue([
      for k, v in var.dx_hosted_transit_virtual_interface_accepters : (
        v.prefix_pool_allocated_count_ipv4 == null || (v.prefix_pool_allocated_count_ipv4 >= 0 && v.prefix_pool_allocated_count_ipv4 <= 1000)
      )
    ])
    error_message = "must be between 0 and 1000"
  }
  validation {
    condition = alltrue([
      for k, v in var.dx_hosted_transit_virtual_interface_accepters : (
        v.prefix_pool_allocated_count_ipv6 == null || (v.prefix_pool_allocated_count_ipv6 >= 0 && v.prefix_pool_allocated_count_ipv6 <= 1000)
      )
    ])
    error_message = "must be between 0 and 1000"
  }
}

