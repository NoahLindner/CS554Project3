variable "container_name" {
  description = "Name of the API container"
  type        = string
}

variable "host_port" {
  description = "Host port exposed for the API"
  type        = number
}

variable "service_name" {
  description = "Service name reported by the API"
  type        = string
}

variable "network_name" {
  description = "Docker network name"
  type        = string
}