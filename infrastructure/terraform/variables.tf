variable "docker_host" {
  description = "Docker Engine connection endpoint"
  type        = string

  validation {
    condition     = length(trimspace(var.docker_host)) > 0
    error_message = "Docker host endpoint must not be empty."
  }
}

variable "app_image" {
  description = "Existing local application Docker image tag"
  type        = string

  validation {
    condition     = length(trimspace(var.app_image)) > 0
    error_message = "Application image must not be empty."
  }
}

variable "network_name" {
  description = "Name of the Terraform-managed Docker network"
  type        = string
  default     = "ai-devops-m4-network"

  validation {
    condition     = can(regex("^[a-z0-9][a-z0-9_.-]*$", var.network_name))
    error_message = "Network name must contain valid lowercase characters."
  }
}

variable "container_name" {
  description = "Name of the Terraform-managed application container"
  type        = string
  default     = "ai-devops-platform-m4"

  validation {
    condition     = can(regex("^[a-z0-9][a-z0-9_.-]*$", var.container_name))
    error_message = "Container name must contain valid lowercase characters."
  }
}

variable "host_port" {
  description = "Application port published on the host"
  type        = number
  default     = 5001

  validation {
    condition = (
      var.host_port >= 1024 &&
      var.host_port <= 65535 &&
      floor(var.host_port) == var.host_port
    )
    error_message = "Host port must be an integer between 1024 and 65535."
  }
}

variable "app_env" {
  description = "Application runtime environment"
  type        = string
  default     = "development"

  validation {
    condition     = contains(["development", "testing"], var.app_env)
    error_message = "Application environment must be development or testing."
  }
}

variable "restart_policy" {
  description = "Docker container restart policy"
  type        = string
  default     = "unless-stopped"

  validation {
    condition     = contains(["no", "always", "unless-stopped"], var.restart_policy)
    error_message = "Restart policy must be no, always or unless-stopped."
  }
}

variable "health_wait_timeout" {
  description = "Maximum time in seconds to wait for container health"
  type        = number
  default     = 120

  validation {
    condition = (
      var.health_wait_timeout >= 30 &&
      var.health_wait_timeout <= 300 &&
      floor(var.health_wait_timeout) == var.health_wait_timeout
    )
    error_message = "Health wait timeout must be an integer between 30 and 300 seconds."
  }
}
