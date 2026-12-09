variable "wafregional_web_acl_associations" {
  description = <<EOT
Map of wafregional_web_acl_associations, attributes below
Required:
    - resource_arn
    - web_acl_id
Optional:
    - region
    - timeouts (block):
        - create (optional)
EOT

  type = map(object({
    resource_arn = string
    web_acl_id   = string
    region       = optional(string)
    timeouts = optional(object({
      create = optional(string)
    }))
  }))
  # Note: 1 additional provider-side validator is enforced at apply time but not mirrored as validation{} blocks here (bespoke or non-mechanically-translatable).
}

