variable "rotation_days" {
  description = "Number of days between rotations. Must be >= 1."
  type        = number
  default     = 30

  validation {
    condition     = var.rotation_days >= 1
    error_message = "rotation_days must be >= 1."
  }
}

variable "record_run_time" {
  description = "If true, also emits a stable timestamp of when the module was first applied."
  type        = bool
  default     = true
}
