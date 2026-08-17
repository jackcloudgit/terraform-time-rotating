resource "time_rotating" "this" {
  count = var.enabled ? 1 : 0

  rotation_days = var.rotation_days
}

resource "time_static" "run_time" {
  count = var.enabled && var.record_run_time ? 1 : 0
}
