variable "kafka_cluster_id" {
  type = string
}

variable "rest_endpoint" {
  type = string
}

variable "kafka_api_key" {
  type      = string
  sensitive = true
}

variable "kafka_api_secret" {
  type      = string
  sensitive = true
}

variable "topics" {
  type = map(object({
    partitions   = number
    retention_ms = string
  }))
}
