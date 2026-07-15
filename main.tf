resource "time_rotating" "this" {
  rotation_days = var.rotation_days
}

resource "time_static" "run_time" {
  count = var.record_run_time ? 1 : 0
}
