variable "name" {
  type        = string
  description = "name of cluster "
}
variable "node_type" {
  type        = string
  description = "node type of redis"
}

variable "engine" {
  type        = string
  description = "engine of instance "
}
variable "engine_version" {
  type        = string
  description = "engine version of redis"
}
variable "num_cache_clusters" {
  type        = number
  description = "number of cluster "
  default     = 1
}
variable "security_group_ids" {
  type        = list(string)
  description = "Security group id"
}
variable "parameter_group_name" {
  type        = string
  description = "parameter group name"
}
variable "test_subnet_name" {
  type        = string
  description = "subnet name for redis"
}
variable "subnet_ids" {
  type        = list(string)
  description = "subnet_ids"
}
variable "port" {
  type        = number
  description = "port for redis"
  default     = 6379
}
variable "snapshot_retention_limit" {
  type        = number
  description = "keep snapshot for backup "
}
variable "transit_encryption_enabled" {
  type        = bool
  description = "transit encryption enabled"
}
variable "auto_minor_version_upgrade" {
  description = "Indicates whether minor engine upgrades are applied automatically to the cache cluster during the maintenance window."
  type        = bool
  default     = true
}
variable "apply_immediately" {
  description = "Specifies whether modifications are applied immediately or during the next maintenance window."
  type        = bool
  default     = true
}
variable "maintenance_window" {
  description = "Specifies the weekly time range for maintenance on the cache cluster in UTC (format: ddd:hh:mm-ddd:hh:mm)"
  type        = string
  default     = "sun:05:00-sun:06:00"
}
variable "snapshot_window" {
  description = "Daily time range (UTC) during which ElastiCache will take a snapshot of the cluster. Format: hh24:mi-hh24:mi"
  type        = string
  default     = "01:30-02:30"
}

# variable "num_node_groups" {
#   description = "Number of node groups (shards) for cluster mode enabled Redis"
#   type        = number
#   default     = 0
# }

variable "replicas_per_node_group" {
  description = "Number of replica nodes in each node group (shard)"
  type        = number
  default     = 0
}


variable "automatic_failover_enabled" {
  description = "Specifies whether a read replica is automatically promoted to primary if the existing primary fails"
  type        = bool
  default     = false
}

variable "multi_az_enabled" {
  description = "Enables Multi-AZ for the replication group"
  type        = bool
  default     = false
}

variable "at_rest_encryption_enabled" {
  description = "Whether to enable encryption at rest"
  type        = bool
  default     = false
}

variable "auth_token_update_strategy" {
  description = "Strategy to update the Redis AUTH token. Valid values: 'SET', 'ROTATE', 'DELETE'"
  type        = string
  default     = "ROTATE"
}

variable "data_tiering_enabled" {
  description = "Enables data tiering for clusters using supported node types"
  type        = bool
  default     = false
}

variable "cluster_mode" {
  description = "Whether to enable cluster mode (sharded Redis). If false, classic replication group is used"
  type        = bool
  default     = false
}

variable "region" {
  type        = string
  description = "region of instance"
}
variable "role_arn" {
  type        = string
  description = "role arn"
}