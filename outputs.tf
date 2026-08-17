output "rotation_rfc3339" {
  description = "RFC3339 timestamp of the current rotation window. Changes every rotation_days days. null when enabled = false."
  value       = var.enabled ? time_rotating.this[0].rfc3339 : null
}

output "rotation_id" {
  description = "Stable ID derived from the current rotation timestamp, formatted per rotation_id_format. Suitable for use in `triggers` blocks."
  value       = var.enabled ? format(var.rotation_id_format, time_rotating.this[0].unix) : null
}

output "run_time_rfc3339" {
  description = "RFC3339 timestamp of the first apply. null when track_first_apply = false."
  value       = var.enabled && var.track_first_apply ? time_static.run_time[0].rfc3339 : null
}

output "tags" {
  description = "Echoes the metadata_tags map passed in by the caller."
  value       = var.metadata_tags
}
