output "rotation_rfc3339" {
  description = "RFC3339 timestamp of the current rotation window. Changes every rotation_days days."
  value       = time_rotating.this.rfc3339
}

output "rotation_id" {
  description = "Stable ID (unix seconds as string) derived from the current rotation timestamp. Suitable for use in `triggers` blocks."
  value       = "${var.rotation_id_prefix}${time_rotating.this.unix}"
}

output "run_time_rfc3339" {
  description = "RFC3339 timestamp of the first apply. null when record_run_time = false."
  value       = var.record_run_time ? time_static.run_time[0].rfc3339 : null
}
