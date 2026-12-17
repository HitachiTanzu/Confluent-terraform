output "environment_id" {
  value = confluent_environment.dev.id
}

output "kafka_cluster_id" {
  value = confluent_kafka_cluster.basic.id
}

output "schema_registry_id" {
  value = data.confluent_schema_registry_cluster.dev.id
}

output "topic_names" {
  value = keys(module.kafka_topics.topic_names)
}
output "topic_names" {
  value = keys(confluent_kafka_topic.topics)
}
