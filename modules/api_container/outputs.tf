output "container_name" {
  value = docker_container.api.name
}

output "endpoint" {
  value = "http://localhost:${var.host_port}"
}