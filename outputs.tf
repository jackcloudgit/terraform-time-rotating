output "rotation_rfc3339" {
  description = "RFC3339 timestamp of the current rotation window. Changes every rotation_days days. null when enabled = false."
  value       = var.enabled ? time_rotating.this[0].rfc3339 : null
}

output "rotation_id" {
  description = "Stable ID (unix seconds as string) derived from the current rotation timestamp. Suitable for use in `triggers` blocks."
  value       = var.enabled ? "${var.rotation_id_prefix}${time_rotating.this[0].unix}${var.rotation_id_suffix}" : null
}

output "run_time_rfc3339" {
  description = "RFC3339 timestamp of the first apply. null when record_run_time = false."
  value       = var.enabled && var.record_run_time ? time_static.run_time[0].rfc3339 : null
}

output "tags" {
  description = "Echoes the resource_tags map passed in by the caller."
  value       = var.resource_tags
}
