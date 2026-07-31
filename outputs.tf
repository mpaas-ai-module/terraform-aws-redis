output "primary_endpoint" { value = aws_elasticache_replication_group.example.primary_endpoint_address }

# ---- Added producer outputs for DAG wiring (mpaas-ai-module migration) ----
output "example_arn" {
  value = aws_elasticache_replication_group.example.arn
}
output "example_primary_endpoint_address" {
  value = aws_elasticache_replication_group.example.primary_endpoint_address
}
output "example_reader_endpoint_address" {
  value = aws_elasticache_replication_group.example.reader_endpoint_address
}
