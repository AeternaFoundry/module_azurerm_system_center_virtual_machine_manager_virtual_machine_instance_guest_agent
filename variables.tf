variable "system_center_virtual_machine_manager_virtual_machine_instance_guest_agents" {
  description = <<EOT
Map of system_center_virtual_machine_manager_virtual_machine_instance_guest_agents, attributes below
Required:
    - password (or both of the two fields below)
    - password_key_vault_id (with password_key_vault_secret_name, reads password from Key Vault instead)
    - password_key_vault_secret_name (with password_key_vault_id, reads password from Key Vault instead)
    - scoped_resource_id
    - username
Optional:
    - provisioning_action
    - timeouts (block):
        - create (optional)
        - delete (optional)
        - read (optional)
EOT

  type = map(object({
    password                       = optional(string)
    password_key_vault_id          = optional(string)
    password_key_vault_secret_name = optional(string)
    scoped_resource_id             = string
    username                       = string
    provisioning_action            = optional(string)
    timeouts = optional(object({
      create = optional(string)
      delete = optional(string)
      read   = optional(string)
    }))
  }))
  validation {
    condition = alltrue([
      for k, v in var.system_center_virtual_machine_manager_virtual_machine_instance_guest_agents : (
        v.password != null || (v.password_key_vault_id != null && v.password_key_vault_secret_name != null)
      )
    ])
    error_message = "must set password, or both password_key_vault_id and password_key_vault_secret_name"
  }
  validation {
    condition = alltrue([
      for k, v in var.system_center_virtual_machine_manager_virtual_machine_instance_guest_agents : (
        (v.password_key_vault_id == null) == (v.password_key_vault_secret_name == null)
      )
    ])
    error_message = "must set both password_key_vault_id and password_key_vault_secret_name, or neither"
  }
  validation {
    condition = alltrue([
      for k, v in var.system_center_virtual_machine_manager_virtual_machine_instance_guest_agents : (
        can(regex("^(/[^/]+/[^/]+)+$", v.scoped_resource_id))
      )
    ])
    error_message = "must be a valid Azure resource ID"
  }
  validation {
    condition = alltrue([
      for k, v in var.system_center_virtual_machine_manager_virtual_machine_instance_guest_agents : (
        length(v.username) > 0
      )
    ])
    error_message = "must not be empty"
  }
  validation {
    condition = alltrue([
      for k, v in var.system_center_virtual_machine_manager_virtual_machine_instance_guest_agents : (
        v.password == null || (length(v.password) > 0)
      )
    ])
    error_message = "must not be empty"
  }
  validation {
    condition = alltrue([
      for k, v in var.system_center_virtual_machine_manager_virtual_machine_instance_guest_agents : (
        v.provisioning_action == null || (contains(["install", "repair", "uninstall"], v.provisioning_action))
      )
    ])
    error_message = "must be one of: \"install\", \"repair\", \"uninstall\""
  }
}

