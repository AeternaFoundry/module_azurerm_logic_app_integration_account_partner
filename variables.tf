variable "logic_app_integration_account_partners" {
  description = <<EOT
Map of logic_app_integration_account_partners, attributes below
Required:
    - integration_account_name
    - name
    - resource_group_name
    - business_identity (block):
        - qualifier (required)
        - value (required)
Optional:
    - metadata
    - timeouts (block):
        - create (optional)
        - delete (optional)
        - read (optional)
        - update (optional)
EOT

  type = map(object({
    integration_account_name = string
    name                     = string
    resource_group_name      = string
    metadata                 = optional(string)
    business_identity = list(object({
      qualifier = string
      value     = string
    }))
    timeouts = optional(object({
      create = optional(string)
      delete = optional(string)
      read   = optional(string)
      update = optional(string)
    }))
  }))
  validation {
    condition = alltrue([
      for k, v in var.logic_app_integration_account_partners : (
        length(v.business_identity) >= 1
      )
    ])
    error_message = "Each business_identity list must contain at least 1 items"
  }
  validation {
    condition = alltrue([
      for k, v in var.logic_app_integration_account_partners : (
        (length(v.name) >= 0 && length(v.name) <= 80) && (can(regex("^[A-Za-z0-9-().]+$", v.name)))
      )
    ])
    error_message = "all of: must be between 0 and 80 characters; contains only letters, numbers, dots, parentheses and hyphens"
  }
  validation {
    condition = alltrue([
      for k, v in var.logic_app_integration_account_partners : (
        length(v.resource_group_name) <= 90
      )
    ])
    error_message = "[from resourcegroups.ValidateName: invalid when len(value) > 90]"
  }
  validation {
    condition = alltrue([
      for k, v in var.logic_app_integration_account_partners : (
        !endswith(v.resource_group_name, ".")
      )
    ])
    error_message = "[from resourcegroups.ValidateName: must not end with \".\"]"
  }
  validation {
    condition = alltrue([
      for k, v in var.logic_app_integration_account_partners : (
        length(v.resource_group_name) != 0
      )
    ])
    error_message = "[from resourcegroups.ValidateName: invalid when len(value) == 0]"
  }
  validation {
    condition = alltrue([
      for k, v in var.logic_app_integration_account_partners : (
        can(regex("^[-\\w._()]+$", v.resource_group_name))
      )
    ])
    error_message = "[from resourcegroups.ValidateName: must match ^[-\\w._()]+$]"
  }
  validation {
    condition = alltrue([
      for k, v in var.logic_app_integration_account_partners : (
        can(regex("^[\\w-().]{1,80}$", v.integration_account_name))
      )
    ])
    error_message = "Integration name can contain only letters, numbers, '_','-', '(', ')' or '.'"
  }
  validation {
    condition = alltrue([
      for k, v in var.logic_app_integration_account_partners : (
        alltrue([for item in v.business_identity : (can(regex("^[A-Za-z0-9]+$", item.qualifier)))])
      )
    ])
    error_message = "contains only letters and numbers"
  }
  validation {
    condition = alltrue([
      for k, v in var.logic_app_integration_account_partners : (
        alltrue([for item in v.business_identity : ((length(item.value) >= 0 && length(item.value) <= 128) && (can(regex("^[A-Za-z0-9-() ._]+$", item.value))))])
      )
    ])
    error_message = "all of: must be between 0 and 128 characters; contains only letters, numbers, dots, parentheses, hyphens and underscores"
  }
  validation {
    condition = alltrue([
      for k, v in var.logic_app_integration_account_partners : (
        v.metadata == null || (can(jsondecode(v.metadata)))
      )
    ])
    error_message = "must be valid JSON"
  }
}

