variable "rotation_period_days" {
  description = "Number of days between rotations. Must be >= 1."
  type        = number
  default     = 30

  validation {
    condition     = var.rotation_period_days >= 1
    error_message = "rotation_period_days must be >= 1."
  }
}

variable "track_first_apply" {
  description = "If true, also emits a stable timestamp of when the module was first applied."
  type        = bool
  default     = true
}

variable "rotation_id_format" {
  description = "Format string for rotation_id. Must contain exactly one %s placeholder for the unix timestamp."
  type        = string
  default     = "%s"

  validation {
    condition     = can(format(var.rotation_id_format, "0"))
    error_message = "rotation_id_format must be a valid format string containing a %s placeholder."
  }
}

variable "enabled" {
  description = "Set to false to disable creation of all resources in this module."
  type        = bool
  default     = true
}

variable "resource_tags" {
  description = "Arbitrary map of metadata tags for callers to attach to this module's outputs for tracking/reporting purposes."
  type        = map(string)
  default     = {}

  validation {
    condition     = length(var.resource_tags) <= 10
    error_message = "resource_tags may contain at most 10 entries."
  }
}
