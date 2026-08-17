resource "time_rotating" "this" {
  count = var.enabled ? 1 : 0

  rotation_days = var.rotation_period_days
}

resource "time_static" "run_time" {
  count = var.enabled && var.track_first_apply ? 1 : 0
}
