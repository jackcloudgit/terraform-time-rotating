resource "time_rotating" "this" {
  count = var.enabled ? 1 : 0

  rotation_days = var.rotation_period_days
}

resource "time_static" "run_time" {
  count = var.enabled && var.run_time_enabled ? 1 : 0
}
