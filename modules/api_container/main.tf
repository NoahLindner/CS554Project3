resource "docker_container" "api" {
  name  = var.container_name
  image = "compose-api:latest"

  env = [
    "PORT=3000",
    "SERVICE_NAME=${var.service_name}",
    "REDIS_HOST=redis-server",
    "REDIS_PORT=6379"
  ]

  ports {
    internal = 3000
    external = var.host_port
  }

  networks_advanced {
    name = var.network_name
  }
}