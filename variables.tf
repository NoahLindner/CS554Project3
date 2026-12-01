variable "host_port" {
  description = "Port for the host machine"
  type        = number
  default     = 3000
}

variable "service_name" {
  description = "name of the API"
  type        = string
  default     = "compose-api"
}