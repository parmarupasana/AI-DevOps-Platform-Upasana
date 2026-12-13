output "network_name" {
  description = "Name of the Terraform-managed Docker network"
  value       = docker_network.platform_network.name
}

output "network_id" {
  description = "ID of the Terraform-managed Docker network"
  value       = docker_network.platform_network.id
}

output "container_name" {
  description = "Name of the application container"
  value       = docker_container.application.name
}

output "container_id" {
  description = "ID of the application container"
  value       = docker_container.application.id
}

output "application_image" {
  description = "Selected application image tag"
  value       = var.app_image
}

output "application_image_id" {
  description = "ID of the selected local application image"
  value       = data.docker_image.application.id
}

output "application_environment" {
  description = "Configured application runtime environment"
  value       = var.app_env
}

output "application_host" {
  description = "Local application host binding"
  value       = "127.0.0.1"
}

output "application_host_port" {
  description = "Published application host port"
  value       = var.host_port
}

output "application_container_port" {
  description = "Internal application container port"
  value       = 5000
}

output "application_restart_policy" {
  description = "Configured application restart policy"
  value       = var.restart_policy
}

output "application_url" {
  description = "Local application URL"
  value       = "http://127.0.0.1:${var.host_port}"
}

output "health_url" {
  description = "Local application health endpoint"
  value       = "http://127.0.0.1:${var.host_port}/health"
}
