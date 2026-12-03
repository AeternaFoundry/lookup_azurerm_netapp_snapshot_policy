variable "netapp_snapshot_policy_lookup" {
  description = <<EOT
Map of netapp_snapshot_policy_lookup, attributes below
Required:
    - account_name
    - name
    - resource_group_name
EOT

  type = map(object({
    account_name        = string
    name                = string
    resource_group_name = string
  }))
  validation {
    condition = alltrue([
      for k, v in var.netapp_snapshot_policy_lookup : (
        can(regex("^[\\da-zA-Z][-_\\da-zA-Z]{3,63}$", v.name))
      )
    ])
    error_message = "must be between 4 and 64 characters in length and start with letters or numbers and contains only letters, numbers, underscore or hyphens"
  }
  validation {
    condition = alltrue([
      for k, v in var.netapp_snapshot_policy_lookup : (
        length(v.resource_group_name) <= 90
      )
    ])
    error_message = "[from resourcegroups.ValidateName: invalid when len(value) > 90]"
  }
  validation {
    condition = alltrue([
      for k, v in var.netapp_snapshot_policy_lookup : (
        !endswith(v.resource_group_name, ".")
      )
    ])
    error_message = "[from resourcegroups.ValidateName: must not end with \".\"]"
  }
  validation {
    condition = alltrue([
      for k, v in var.netapp_snapshot_policy_lookup : (
        length(v.resource_group_name) != 0
      )
    ])
    error_message = "[from resourcegroups.ValidateName: invalid when len(value) == 0]"
  }
  validation {
    condition = alltrue([
      for k, v in var.netapp_snapshot_policy_lookup : (
        can(regex("^[-\\w._()]+$", v.resource_group_name))
      )
    ])
    error_message = "[from resourcegroups.ValidateName: must match ^[-\\w._()]+$]"
  }
  validation {
    condition = alltrue([
      for k, v in var.netapp_snapshot_policy_lookup : (
        can(regex("^[-_\\da-zA-Z]{3,64}$", v.account_name))
      )
    ])
    error_message = "must be between 3 and 64 characters in length and contains only letters, numbers, underscore or hyphens"
  }
}

