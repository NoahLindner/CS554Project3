provider "docker" {}

resource "docker_network" "application_network" {
  name = "redis_api_network"
}

resource "docker_image" "redis_image" {
  name = "redis:7-alpine"
}

resource "docker_container" "redis_server" {
  name  = "redis-server"
  image = docker_image.redis_image.image_id

  networks_advanced {
    name = docker_network.application_network.name
  }
}

module "api_container" {
  source = "./modules/api_container"

  container_name = "compose-api"
  host_port      = var.host_port
  service_name   = var.service_name
  network_name   = docker_network.application_network.name
}