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

variable "rotation_id_prefix" {
  description = "Optional prefix prepended to rotation_id, useful for namespacing across environments."
  type        = string
  default     = ""
}

variable "rotation_id_suffix" {
  description = "Optional suffix appended to rotation_id, useful for namespacing across environments."
  type        = string
  default     = ""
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
