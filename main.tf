resource "aws_elasticache_subnet_group" "example" {
  name       = var.test_subnet_name
  subnet_ids = var.subnet_ids
}
resource "aws_elasticache_replication_group" "example" {
  replication_group_id          = var.name
  description                   = "Aws Elastic Cache"
  node_type                     = var.node_type
  engine                        = var.engine
  engine_version                = var.engine_version
  parameter_group_name          = var.parameter_group_name
  port                          = var.port
  num_cache_clusters            = var.num_cache_clusters
  subnet_group_name             = aws_elasticache_subnet_group.example.name
  security_group_ids            = var.security_group_ids
  transit_encryption_enabled    = var.transit_encryption_enabled
  snapshot_retention_limit      = var.snapshot_retention_limit
  snapshot_window               = var.snapshot_window
  apply_immediately             = var.apply_immediately
  auto_minor_version_upgrade    = var.auto_minor_version_upgrade
  at_rest_encryption_enabled    = var.at_rest_encryption_enabled
  auth_token_update_strategy    = var.auth_token_update_strategy
  data_tiering_enabled          = var.data_tiering_enabled
  maintenance_window            = var.maintenance_window
  replicas_per_node_group       = var.replicas_per_node_group
  automatic_failover_enabled    = var.automatic_failover_enabled
  multi_az_enabled              = var.multi_az_enabled
  # num_node_groups             = 2
  # auth_token                  = ""
}