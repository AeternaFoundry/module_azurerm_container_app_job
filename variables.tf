variable "container_app_jobs" {
  description = <<EOT
Map of container_app_jobs, attributes below
Required:
    - container_app_environment_id
    - location
    - name
    - replica_timeout_in_seconds
    - resource_group_name
    - template (block):
        - container (required, block):
            - args (optional)
            - command (optional)
            - cpu (required)
            - env (optional, block):
                - name (required)
                - secret_name (optional)
                - value (optional)
            - image (required)
            - liveness_probe (optional, block):
                - failure_count_threshold (optional)
                - header (optional, block):
                    - name (required)
                    - value (required)
                - host (optional)
                - initial_delay (optional)
                - interval_seconds (optional)
                - path (optional)
                - port (required)
                - timeout (optional)
                - transport (required)
            - memory (required)
            - name (required)
            - readiness_probe (optional, block):
                - failure_count_threshold (optional)
                - header (optional, block):
                    - name (required)
                    - value (required)
                - host (optional)
                - initial_delay (optional)
                - interval_seconds (optional)
                - path (optional)
                - port (required)
                - success_count_threshold (optional)
                - timeout (optional)
                - transport (required)
            - startup_probe (optional, block):
                - failure_count_threshold (optional)
                - header (optional, block):
                    - name (required)
                    - value (required)
                - host (optional)
                - initial_delay (optional)
                - interval_seconds (optional)
                - path (optional)
                - port (required)
                - timeout (optional)
                - transport (required)
            - volume_mounts (optional, block):
                - name (required)
                - path (required)
                - sub_path (optional)
        - init_container (optional, block):
            - args (optional)
            - command (optional)
            - cpu (optional)
            - env (optional, block):
                - name (required)
                - secret_name (optional)
                - value (optional)
            - image (required)
            - memory (optional)
            - name (required)
            - volume_mounts (optional, block):
                - name (required)
                - path (required)
                - sub_path (optional)
        - volume (optional, block):
            - mount_options (optional)
            - name (required)
            - storage_name (optional)
            - storage_type (optional)
Optional:
    - replica_retry_limit
    - tags
    - workload_profile_name
    - event_trigger_config (block):
        - parallelism (optional)
        - replica_completion_count (optional)
        - scale (optional, block):
            - max_executions (optional)
            - min_executions (optional)
            - polling_interval_in_seconds (optional)
            - rules (optional, block):
                - authentication (optional, block):
                    - secret_name (required)
                    - trigger_parameter (required)
                - custom_rule_type (required)
                - identity_id (optional)
                - metadata (required)
                - name (required)
    - identity (block):
        - identity_ids (optional)
        - type (required)
    - manual_trigger_config (block):
        - parallelism (optional)
        - replica_completion_count (optional)
    - registry (block):
        - identity (optional)
        - password_secret_name (optional)
        - server (required)
        - username (optional)
    - schedule_trigger_config (block):
        - cron_expression (required)
        - parallelism (optional)
        - replica_completion_count (optional)
    - secret (block):
        - identity (optional)
        - key_vault_secret_id (optional)
        - name (required)
        - value (optional)
    - timeouts (block):
        - create (optional)
        - delete (optional)
        - read (optional)
        - update (optional)
EOT

  type = map(object({
    container_app_environment_id = string
    location                     = string
    name                         = string
    replica_timeout_in_seconds   = number
    resource_group_name          = string
    replica_retry_limit          = optional(number)
    tags                         = optional(map(string))
    workload_profile_name        = optional(string)
    template = object({
      container = list(object({
        args    = optional(list(string))
        command = optional(list(string))
        cpu     = number
        env = optional(list(object({
          name        = string
          secret_name = optional(string)
          value       = optional(string)
        })))
        image = string
        liveness_probe = optional(list(object({
          failure_count_threshold = optional(number)
          header = optional(list(object({
            name  = string
            value = string
          })))
          host             = optional(string)
          initial_delay    = optional(number)
          interval_seconds = optional(number)
          path             = optional(string)
          port             = number
          timeout          = optional(number)
          transport        = string
        })))
        memory = string
        name   = string
        readiness_probe = optional(list(object({
          failure_count_threshold = optional(number)
          header = optional(list(object({
            name  = string
            value = string
          })))
          host                    = optional(string)
          initial_delay           = optional(number)
          interval_seconds        = optional(number)
          path                    = optional(string)
          port                    = number
          success_count_threshold = optional(number)
          timeout                 = optional(number)
          transport               = string
        })))
        startup_probe = optional(list(object({
          failure_count_threshold = optional(number)
          header = optional(list(object({
            name  = string
            value = string
          })))
          host             = optional(string)
          initial_delay    = optional(number)
          interval_seconds = optional(number)
          path             = optional(string)
          port             = number
          timeout          = optional(number)
          transport        = string
        })))
        volume_mounts = optional(list(object({
          name     = string
          path     = string
          sub_path = optional(string)
        })))
      }))
      init_container = optional(list(object({
        args    = optional(list(string))
        command = optional(list(string))
        cpu     = optional(number)
        env = optional(list(object({
          name        = string
          secret_name = optional(string)
          value       = optional(string)
        })))
        image  = string
        memory = optional(string)
        name   = string
        volume_mounts = optional(list(object({
          name     = string
          path     = string
          sub_path = optional(string)
        })))
      })))
      volume = optional(list(object({
        mount_options = optional(string)
        name          = string
        storage_name  = optional(string)
        storage_type  = optional(string)
      })))
    })
    event_trigger_config = optional(object({
      parallelism              = optional(number)
      replica_completion_count = optional(number)
      scale = optional(list(object({
        max_executions              = optional(number)
        min_executions              = optional(number)
        polling_interval_in_seconds = optional(number)
        rules = optional(list(object({
          authentication = optional(list(object({
            secret_name       = string
            trigger_parameter = string
          })))
          custom_rule_type = string
          identity_id      = optional(string)
          metadata         = map(string)
          name             = string
        })))
      })))
    }))
    identity = optional(object({
      identity_ids = optional(set(string))
      type         = string
    }))
    manual_trigger_config = optional(object({
      parallelism              = optional(number)
      replica_completion_count = optional(number)
    }))
    registry = optional(list(object({
      identity             = optional(string)
      password_secret_name = optional(string)
      server               = string
      username             = optional(string)
    })))
    schedule_trigger_config = optional(object({
      cron_expression          = string
      parallelism              = optional(number)
      replica_completion_count = optional(number)
    }))
    secret = optional(list(object({
      identity            = optional(string)
      key_vault_secret_id = optional(string)
      name                = string
      value               = optional(string)
    })))
    timeouts = optional(object({
      create = optional(string)
      delete = optional(string)
      read   = optional(string)
      update = optional(string)
    }))
  }))
  validation {
    condition = alltrue([
      for k, v in var.container_app_jobs : (
        length(v.template.container) >= 1
      )
    ])
    error_message = "Each container list must contain at least 1 items"
  }
  validation {
    condition = alltrue([
      for k, v in var.container_app_jobs : (
        (can(regex("^[a-z0-9]([a-z0-9-]*[a-z0-9])?$", v.name))) && (length(v.name) >= 0 && length(v.name) <= 32) && (!can(regex("--", v.name)))
      )
    ])
    error_message = "all of: must consist of lower case alphanumeric characters, or '-', start and end with an alphanumeric character; must be between 0 and 32 characters; must not contain --"
  }
  validation {
    condition = alltrue([
      for k, v in var.container_app_jobs : (
        length(v.resource_group_name) <= 90
      )
    ])
    error_message = "[from resourcegroups.ValidateName: invalid when len(value) > 90]"
  }
  validation {
    condition = alltrue([
      for k, v in var.container_app_jobs : (
        !endswith(v.resource_group_name, ".")
      )
    ])
    error_message = "[from resourcegroups.ValidateName: must not end with \".\"]"
  }
  validation {
    condition = alltrue([
      for k, v in var.container_app_jobs : (
        length(v.resource_group_name) != 0
      )
    ])
    error_message = "[from resourcegroups.ValidateName: invalid when len(value) == 0]"
  }
  validation {
    condition = alltrue([
      for k, v in var.container_app_jobs : (
        can(regex("^[-\\w._()]+$", v.resource_group_name))
      )
    ])
    error_message = "[from resourcegroups.ValidateName: must match ^[-\\w._()]+$]"
  }
  validation {
    condition = alltrue([
      for k, v in var.container_app_jobs : (
        length(trimspace(v.location)) > 0
      )
    ])
    error_message = "must not be empty"
  }
  validation {
    condition = alltrue([
      for k, v in var.container_app_jobs : (
        v.replica_timeout_in_seconds >= 1
      )
    ])
    error_message = "must be at least 1"
  }
  validation {
    condition = alltrue([
      for k, v in var.container_app_jobs : (
        v.workload_profile_name == null || (length(v.workload_profile_name) > 0)
      )
    ])
    error_message = "must not be empty"
  }
  validation {
    condition = alltrue([
      for k, v in var.container_app_jobs : (
        alltrue([for item in v.template.container : (can(regex("^([a-z0-9]\\z)|(^([a-z0-9])([a-z0-9-.]{0,44})([^A-Z\\W])$)", item.name)))])
      )
    ])
    error_message = "[from validate.ContainerAppContainerName: must match ^([a-z0-9]\\z)|(^([a-z0-9])([a-z0-9-.]{0,44})([^A-Z\\W])$)]"
  }
  validation {
    condition = alltrue([
      for k, v in var.container_app_jobs : (
        alltrue([for item in v.template.container : (length(item.image) > 0)])
      )
    ])
    error_message = "must not be empty"
  }
  validation {
    condition = alltrue([
      for k, v in var.container_app_jobs : (
        alltrue([for item in v.template.container : (item.cpu >= 0.1)])
      )
    ])
    error_message = "must be at least 0.1"
  }
  validation {
    condition = alltrue([
      for k, v in var.container_app_jobs : (
        alltrue([for item in v.template.container : (length(item.memory) > 0)])
      )
    ])
    error_message = "must not be empty"
  }
  validation {
    condition = alltrue([
      for k, v in var.container_app_jobs : (
        alltrue([for item in v.template.container : (item.env == null || alltrue([for item in item.env : (length(item.name) > 0)]))])
      )
    ])
    error_message = "must not be empty"
  }
  validation {
    condition = alltrue([
      for k, v in var.container_app_jobs : (
        alltrue([for item in v.template.container : (item.liveness_probe == null || alltrue([for item in item.liveness_probe : (contains(["TCP", "HTTP", "HTTPS"], item.transport))]))])
      )
    ])
    error_message = "must be one of: \"TCP\", \"HTTP\", \"HTTPS\""
  }
  validation {
    condition = alltrue([
      for k, v in var.container_app_jobs : (
        alltrue([for item in v.template.container : (item.liveness_probe == null || alltrue([for item in item.liveness_probe : (item.port >= 1 && item.port <= 65535)]))])
      )
    ])
    error_message = "must be between 1 and 65535"
  }
  validation {
    condition = alltrue([
      for k, v in var.container_app_jobs : (
        alltrue([for item in v.template.container : (item.liveness_probe == null || alltrue([for item in item.liveness_probe : (item.header == null || alltrue([for item in item.header : (length(item.name) > 0)]))]))])
      )
    ])
    error_message = "must not be empty"
  }
  validation {
    condition = alltrue([
      for k, v in var.container_app_jobs : (
        alltrue([for item in v.template.container : (item.liveness_probe == null || alltrue([for item in item.liveness_probe : (item.initial_delay == null || (item.initial_delay >= 0 && item.initial_delay <= 60))]))])
      )
    ])
    error_message = "must be between 0 and 60"
  }
  validation {
    condition = alltrue([
      for k, v in var.container_app_jobs : (
        alltrue([for item in v.template.container : (item.liveness_probe == null || alltrue([for item in item.liveness_probe : (item.interval_seconds == null || (item.interval_seconds >= 1 && item.interval_seconds <= 240))]))])
      )
    ])
    error_message = "must be between 1 and 240"
  }
  validation {
    condition = alltrue([
      for k, v in var.container_app_jobs : (
        alltrue([for item in v.template.container : (item.liveness_probe == null || alltrue([for item in item.liveness_probe : (item.timeout == null || (item.timeout >= 1 && item.timeout <= 240))]))])
      )
    ])
    error_message = "must be between 1 and 240"
  }
  validation {
    condition = alltrue([
      for k, v in var.container_app_jobs : (
        alltrue([for item in v.template.container : (item.liveness_probe == null || alltrue([for item in item.liveness_probe : (item.failure_count_threshold == null || (item.failure_count_threshold >= 1 && item.failure_count_threshold <= 30))]))])
      )
    ])
    error_message = "must be between 1 and 30"
  }
  validation {
    condition = alltrue([
      for k, v in var.container_app_jobs : (
        alltrue([for item in v.template.container : (item.readiness_probe == null || alltrue([for item in item.readiness_probe : (contains([for v in ["TCP", "HTTP", "HTTPS"] : lower(v)], lower(item.transport)))]))])
      )
    ])
    error_message = "must be one of: \"TCP\", \"HTTP\", \"HTTPS\""
  }
  validation {
    condition = alltrue([
      for k, v in var.container_app_jobs : (
        alltrue([for item in v.template.container : (item.readiness_probe == null || alltrue([for item in item.readiness_probe : (item.port >= 1 && item.port <= 65535)]))])
      )
    ])
    error_message = "must be between 1 and 65535"
  }
  validation {
    condition = alltrue([
      for k, v in var.container_app_jobs : (
        alltrue([for item in v.template.container : (item.readiness_probe == null || alltrue([for item in item.readiness_probe : (item.header == null || alltrue([for item in item.header : (length(item.name) > 0)]))]))])
      )
    ])
    error_message = "must not be empty"
  }
  validation {
    condition = alltrue([
      for k, v in var.container_app_jobs : (
        alltrue([for item in v.template.container : (item.readiness_probe == null || alltrue([for item in item.readiness_probe : (item.initial_delay == null || (item.initial_delay >= 0 && item.initial_delay <= 60))]))])
      )
    ])
    error_message = "must be between 0 and 60"
  }
  validation {
    condition = alltrue([
      for k, v in var.container_app_jobs : (
        alltrue([for item in v.template.container : (item.readiness_probe == null || alltrue([for item in item.readiness_probe : (item.interval_seconds == null || (item.interval_seconds >= 1 && item.interval_seconds <= 240))]))])
      )
    ])
    error_message = "must be between 1 and 240"
  }
  validation {
    condition = alltrue([
      for k, v in var.container_app_jobs : (
        alltrue([for item in v.template.container : (item.readiness_probe == null || alltrue([for item in item.readiness_probe : (item.timeout == null || (item.timeout >= 1 && item.timeout <= 240))]))])
      )
    ])
    error_message = "must be between 1 and 240"
  }
  validation {
    condition = alltrue([
      for k, v in var.container_app_jobs : (
        alltrue([for item in v.template.container : (item.readiness_probe == null || alltrue([for item in item.readiness_probe : (item.failure_count_threshold == null || (item.failure_count_threshold >= 1 && item.failure_count_threshold <= 48))]))])
      )
    ])
    error_message = "must be between 1 and 48"
  }
  validation {
    condition = alltrue([
      for k, v in var.container_app_jobs : (
        alltrue([for item in v.template.container : (item.readiness_probe == null || alltrue([for item in item.readiness_probe : (item.success_count_threshold == null || (item.success_count_threshold >= 1 && item.success_count_threshold <= 10))]))])
      )
    ])
    error_message = "must be between 1 and 10"
  }
  validation {
    condition = alltrue([
      for k, v in var.container_app_jobs : (
        alltrue([for item in v.template.container : (item.startup_probe == null || alltrue([for item in item.startup_probe : (contains(["TCP", "HTTP", "HTTPS"], item.transport))]))])
      )
    ])
    error_message = "must be one of: \"TCP\", \"HTTP\", \"HTTPS\""
  }
  validation {
    condition = alltrue([
      for k, v in var.container_app_jobs : (
        alltrue([for item in v.template.container : (item.startup_probe == null || alltrue([for item in item.startup_probe : (item.port >= 1 && item.port <= 65535)]))])
      )
    ])
    error_message = "must be between 1 and 65535"
  }
  validation {
    condition = alltrue([
      for k, v in var.container_app_jobs : (
        alltrue([for item in v.template.container : (item.startup_probe == null || alltrue([for item in item.startup_probe : (item.header == null || alltrue([for item in item.header : (length(item.name) > 0)]))]))])
      )
    ])
    error_message = "must not be empty"
  }
  validation {
    condition = alltrue([
      for k, v in var.container_app_jobs : (
        alltrue([for item in v.template.container : (item.startup_probe == null || alltrue([for item in item.startup_probe : (item.initial_delay == null || (item.initial_delay >= 0 && item.initial_delay <= 60))]))])
      )
    ])
    error_message = "must be between 0 and 60"
  }
  validation {
    condition = alltrue([
      for k, v in var.container_app_jobs : (
        alltrue([for item in v.template.container : (item.startup_probe == null || alltrue([for item in item.startup_probe : (item.interval_seconds == null || (item.interval_seconds >= 1 && item.interval_seconds <= 240))]))])
      )
    ])
    error_message = "must be between 1 and 240"
  }
  validation {
    condition = alltrue([
      for k, v in var.container_app_jobs : (
        alltrue([for item in v.template.container : (item.startup_probe == null || alltrue([for item in item.startup_probe : (item.timeout == null || (item.timeout >= 1 && item.timeout <= 240))]))])
      )
    ])
    error_message = "must be between 1 and 240"
  }
  validation {
    condition = alltrue([
      for k, v in var.container_app_jobs : (
        alltrue([for item in v.template.container : (item.startup_probe == null || alltrue([for item in item.startup_probe : (item.failure_count_threshold == null || (item.failure_count_threshold >= 1 && item.failure_count_threshold <= 240))]))])
      )
    ])
    error_message = "must be between 1 and 240"
  }
  validation {
    condition = alltrue([
      for k, v in var.container_app_jobs : (
        alltrue([for item in v.template.container : (item.volume_mounts == null || alltrue([for item in item.volume_mounts : (length(item.name) > 0)]))])
      )
    ])
    error_message = "must not be empty"
  }
  validation {
    condition = alltrue([
      for k, v in var.container_app_jobs : (
        alltrue([for item in v.template.container : (item.volume_mounts == null || alltrue([for item in item.volume_mounts : (length(item.path) > 0)]))])
      )
    ])
    error_message = "must not be empty"
  }
  validation {
    condition = alltrue([
      for k, v in var.container_app_jobs : (
        alltrue([for item in v.template.container : (item.volume_mounts == null || alltrue([for item in item.volume_mounts : (item.sub_path == null || (length(item.sub_path) > 0))]))])
      )
    ])
    error_message = "must not be empty"
  }
  validation {
    condition = alltrue([
      for k, v in var.container_app_jobs : (
        v.template.init_container == null || alltrue([for item in v.template.init_container : (can(regex("^([a-z0-9]\\z)|(^([a-z0-9])([a-z0-9-.]{0,44})([^A-Z\\W])$)", item.name)))])
      )
    ])
    error_message = "[from validate.ContainerAppContainerName: must match ^([a-z0-9]\\z)|(^([a-z0-9])([a-z0-9-.]{0,44})([^A-Z\\W])$)]"
  }
  validation {
    condition = alltrue([
      for k, v in var.container_app_jobs : (
        v.template.init_container == null || alltrue([for item in v.template.init_container : (length(item.image) > 0)])
      )
    ])
    error_message = "must not be empty"
  }
  validation {
    condition = alltrue([
      for k, v in var.container_app_jobs : (
        v.template.init_container == null || alltrue([for item in v.template.init_container : (item.cpu == null || (item.cpu >= 0.1))])
      )
    ])
    error_message = "must be at least 0.1"
  }
  validation {
    condition = alltrue([
      for k, v in var.container_app_jobs : (
        v.template.init_container == null || alltrue([for item in v.template.init_container : (item.memory == null || (length(item.memory) > 0))])
      )
    ])
    error_message = "must not be empty"
  }
  validation {
    condition = alltrue([
      for k, v in var.container_app_jobs : (
        v.template.init_container == null || alltrue([for item in v.template.init_container : (item.env == null || alltrue([for item in item.env : (length(item.name) > 0)]))])
      )
    ])
    error_message = "must not be empty"
  }
  validation {
    condition = alltrue([
      for k, v in var.container_app_jobs : (
        v.template.init_container == null || alltrue([for item in v.template.init_container : (item.volume_mounts == null || alltrue([for item in item.volume_mounts : (length(item.name) > 0)]))])
      )
    ])
    error_message = "must not be empty"
  }
  validation {
    condition = alltrue([
      for k, v in var.container_app_jobs : (
        v.template.init_container == null || alltrue([for item in v.template.init_container : (item.volume_mounts == null || alltrue([for item in item.volume_mounts : (length(item.path) > 0)]))])
      )
    ])
    error_message = "must not be empty"
  }
  validation {
    condition = alltrue([
      for k, v in var.container_app_jobs : (
        v.template.init_container == null || alltrue([for item in v.template.init_container : (item.volume_mounts == null || alltrue([for item in item.volume_mounts : (item.sub_path == null || (length(item.sub_path) > 0))]))])
      )
    ])
    error_message = "must not be empty"
  }
  validation {
    condition = alltrue([
      for k, v in var.container_app_jobs : (
        v.template.volume == null || alltrue([for item in v.template.volume : (length(item.name) > 0)])
      )
    ])
    error_message = "must not be empty"
  }
  validation {
    condition = alltrue([
      for k, v in var.container_app_jobs : (
        v.template.volume == null || alltrue([for item in v.template.volume : (item.storage_type == null || (contains(["AzureFile", "EmptyDir", "NfsAzureFile", "Secret"], item.storage_type)))])
      )
    ])
    error_message = "must be one of: \"AzureFile\", \"EmptyDir\", \"NfsAzureFile\", \"Secret\""
  }
  validation {
    condition = alltrue([
      for k, v in var.container_app_jobs : (
        v.template.volume == null || alltrue([for item in v.template.volume : (item.mount_options == null || (length(item.mount_options) > 0))])
      )
    ])
    error_message = "must not be empty"
  }
  validation {
    condition = alltrue([
      for k, v in var.container_app_jobs : (
        v.secret == null || alltrue([for item in v.secret : (item.identity == null || ((can(regex("^(/[^/]+/[^/]+)+$", item.identity))) || (contains(["System"], item.identity))))])
      )
    ])
    error_message = "any of: must be a valid Azure resource ID; must be one of: \"System\""
  }
  validation {
    condition = alltrue([
      for k, v in var.container_app_jobs : (
        v.replica_retry_limit == null || (v.replica_retry_limit >= 0)
      )
    ])
    error_message = "must be at least 0"
  }
  validation {
    condition = alltrue([
      for k, v in var.container_app_jobs : (
        v.registry == null || alltrue([for item in v.registry : (length(item.server) > 0)])
      )
    ])
    error_message = "must not be empty"
  }
  validation {
    condition = alltrue([
      for k, v in var.container_app_jobs : (
        v.event_trigger_config == null || (v.event_trigger_config.parallelism == null || (v.event_trigger_config.parallelism >= 1))
      )
    ])
    error_message = "must be at least 1"
  }
  validation {
    condition = alltrue([
      for k, v in var.container_app_jobs : (
        v.event_trigger_config == null || (v.event_trigger_config.replica_completion_count == null || (v.event_trigger_config.replica_completion_count >= 1))
      )
    ])
    error_message = "must be at least 1"
  }
  validation {
    condition = alltrue([
      for k, v in var.container_app_jobs : (
        v.event_trigger_config == null || (v.event_trigger_config.scale == null || alltrue([for item in v.event_trigger_config.scale : (item.max_executions == null || (item.max_executions >= 1))]))
      )
    ])
    error_message = "must be at least 1"
  }
  validation {
    condition = alltrue([
      for k, v in var.container_app_jobs : (
        v.event_trigger_config == null || (v.event_trigger_config.scale == null || alltrue([for item in v.event_trigger_config.scale : (item.min_executions == null || (item.min_executions >= 0))]))
      )
    ])
    error_message = "must be at least 0"
  }
  validation {
    condition = alltrue([
      for k, v in var.container_app_jobs : (
        v.event_trigger_config == null || (v.event_trigger_config.scale == null || alltrue([for item in v.event_trigger_config.scale : (item.polling_interval_in_seconds == null || (item.polling_interval_in_seconds >= 1))]))
      )
    ])
    error_message = "must be at least 1"
  }
  validation {
    condition = alltrue([
      for k, v in var.container_app_jobs : (
        v.event_trigger_config == null || (v.event_trigger_config.scale == null || alltrue([for item in v.event_trigger_config.scale : (item.rules == null || alltrue([for item in item.rules : (length(item.name) != 1)]))]))
      )
    ])
    error_message = "[from validate.LowerCaseAlphaNumericWithHyphensAndPeriods: invalid when len(value) == 1]"
  }
  validation {
    condition = alltrue([
      for k, v in var.container_app_jobs : (
        v.event_trigger_config == null || (v.event_trigger_config.scale == null || alltrue([for item in v.event_trigger_config.scale : (item.rules == null || alltrue([for item in item.rules : (can(regex("^[a-z0-9]$", item.name)))]))]))
      )
    ])
    error_message = "[from validate.LowerCaseAlphaNumericWithHyphensAndPeriods: must match ^[a-z0-9]$]"
  }
  validation {
    condition = alltrue([
      for k, v in var.container_app_jobs : (
        v.event_trigger_config == null || (v.event_trigger_config.scale == null || alltrue([for item in v.event_trigger_config.scale : (item.rules == null || alltrue([for item in item.rules : (contains(["activemq", "artemis-queue", "kafka", "pulsar", "aws-cloudwatch", "aws-dynamodb", "aws-dynamodb-streams", "aws-kinesis-stream", "aws-sqs-queue", "azure-app-insights", "azure-blob", "azure-data-explorer", "azure-eventhub", "azure-log-analytics", "azure-monitor", "azure-pipelines", "azure-servicebus", "azure-queue", "cassandra", "cpu", "cron", "datadog", "elasticsearch", "external", "external-push", "gcp-stackdriver", "gcp-storage", "gcp-pubsub", "graphite", "http", "huawei-cloudeye", "ibmmq", "influxdb", "kubernetes-workload", "liiklus", "memory", "metrics-api", "mongodb", "mssql", "mysql", "nats-jetstream", "stan", "tcp", "new-relic", "openstack-metric", "openstack-swift", "postgresql", "predictkube", "prometheus", "rabbitmq", "redis", "redis-cluster", "redis-sentinel", "redis-streams", "redis-cluster-streams", "redis-sentinel-streams", "selenium-grid", "solace-event-queue", "github-runner"], item.custom_rule_type))]))]))
      )
    ])
    error_message = "must be one of: \"activemq\", \"artemis-queue\", \"kafka\", \"pulsar\", \"aws-cloudwatch\", \"aws-dynamodb\", \"aws-dynamodb-streams\", \"aws-kinesis-stream\", \"aws-sqs-queue\", \"azure-app-insights\", \"azure-blob\", \"azure-data-explorer\", \"azure-eventhub\", \"azure-log-analytics\", \"azure-monitor\", \"azure-pipelines\", \"azure-servicebus\", \"azure-queue\", \"cassandra\", \"cpu\", \"cron\", \"datadog\", \"elasticsearch\", \"external\", \"external-push\", \"gcp-stackdriver\", \"gcp-storage\", \"gcp-pubsub\", \"graphite\", \"http\", \"huawei-cloudeye\", \"ibmmq\", \"influxdb\", \"kubernetes-workload\", \"liiklus\", \"memory\", \"metrics-api\", \"mongodb\", \"mssql\", \"mysql\", \"nats-jetstream\", \"stan\", \"tcp\", \"new-relic\", \"openstack-metric\", \"openstack-swift\", \"postgresql\", \"predictkube\", \"prometheus\", \"rabbitmq\", \"redis\", \"redis-cluster\", \"redis-sentinel\", \"redis-streams\", \"redis-cluster-streams\", \"redis-sentinel-streams\", \"selenium-grid\", \"solace-event-queue\", \"github-runner\""
  }
  validation {
    condition = alltrue([
      for k, v in var.container_app_jobs : (
        v.event_trigger_config == null || (v.event_trigger_config.scale == null || alltrue([for item in v.event_trigger_config.scale : (item.rules == null || alltrue([for item in item.rules : (item.authentication == null || alltrue([for item in item.authentication : (length(item.trigger_parameter) > 0)]))]))]))
      )
    ])
    error_message = "must not be empty"
  }
  validation {
    condition = alltrue([
      for k, v in var.container_app_jobs : (
        v.event_trigger_config == null || (v.event_trigger_config.scale == null || alltrue([for item in v.event_trigger_config.scale : (item.rules == null || alltrue([for item in item.rules : (item.identity_id == null || ((can(regex("^(/[^/]+/[^/]+)+$", item.identity_id))) || (contains(["System"], item.identity_id))))]))]))
      )
    ])
    error_message = "any of: must be a valid Azure resource ID; must be one of: \"System\""
  }
  validation {
    condition = alltrue([
      for k, v in var.container_app_jobs : (
        v.schedule_trigger_config == null || (length(v.schedule_trigger_config.cron_expression) > 0)
      )
    ])
    error_message = "must not be empty"
  }
  validation {
    condition = alltrue([
      for k, v in var.container_app_jobs : (
        v.schedule_trigger_config == null || (v.schedule_trigger_config.parallelism == null || (v.schedule_trigger_config.parallelism >= 1))
      )
    ])
    error_message = "must be at least 1"
  }
  validation {
    condition = alltrue([
      for k, v in var.container_app_jobs : (
        v.schedule_trigger_config == null || (v.schedule_trigger_config.replica_completion_count == null || (v.schedule_trigger_config.replica_completion_count >= 1))
      )
    ])
    error_message = "must be at least 1"
  }
  validation {
    condition = alltrue([
      for k, v in var.container_app_jobs : (
        v.manual_trigger_config == null || (v.manual_trigger_config.parallelism == null || (v.manual_trigger_config.parallelism >= 1))
      )
    ])
    error_message = "must be at least 1"
  }
  validation {
    condition = alltrue([
      for k, v in var.container_app_jobs : (
        v.manual_trigger_config == null || (v.manual_trigger_config.replica_completion_count == null || (v.manual_trigger_config.replica_completion_count >= 1))
      )
    ])
    error_message = "must be at least 1"
  }
  validation {
    condition = alltrue([
      for k, v in var.container_app_jobs : (
        v.identity == null || (contains(["UserAssigned", "SystemAssigned", "SystemAssigned, UserAssigned"], v.identity.type))
      )
    ])
    error_message = "must be one of: \"UserAssigned\", \"SystemAssigned\", \"SystemAssigned, UserAssigned\""
  }
  validation {
    condition = alltrue([
      for k, v in var.container_app_jobs : (
        v.identity == null || (v.identity.identity_ids == null || (alltrue([for x in v.identity.identity_ids : can(regex("^(/[^/]+/[^/]+)+$", x))])))
      )
    ])
    error_message = "must be a valid Azure resource ID"
  }
  validation {
    condition = alltrue([
      for k, v in var.container_app_jobs : (
        v.tags == null || (length(v.tags) <= 50)
      )
    ])
    error_message = "[from tags.Validate: invalid when len(value) > 50]"
  }
  # Note: 17 additional provider-side validators are enforced at apply time but not mirrored as validation{} blocks here (bespoke or non-mechanically-translatable).
}

