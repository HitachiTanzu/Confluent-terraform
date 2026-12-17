resource "confluent_kafka_topic" "topic" {

  for_each = var.topics

  kafka_cluster {
    id = var.kafka_cluster_id
  }

  topic_name       = each.key
  partitions_count = each.value.partitions

  rest_endpoint = var.rest_endpoint

  config = {
    "retention.ms" = each.value.retention_ms
  }

  credentials {
    key    = var.kafka_api_key
    secret = var.kafka_api_secret
  }
}
