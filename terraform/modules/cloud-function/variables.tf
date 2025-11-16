variable "project_id" {
  description = "The GCP project ID"
  type        = string
}

variable "function_name" {
  description = "Name of the Cloud Function"
  type        = string
}

variable "region" {
  description = "GCP region"
  type        = string
  default     = "us-central1"
}

variable "runtime" {
  description = "Runtime environment (python39, nodejs18, go119, etc.)"
  type        = string
  default     = "python39"
}

variable "entry_point" {
  description = "Name of the function to execute"
  type        = string
}

variable "source_archive_bucket" {
  description = "GCS bucket containing function source code"
  type        = string
}

variable "source_archive_object" {
  description = "GCS object containing function source code (zip file)"
  type        = string
}

variable "trigger_http" {
  description = "Enable HTTP trigger"
  type        = bool
  default     = false
}

variable "event_trigger" {
  description = "Event trigger configuration"
  type = object({
    event_type = string
    resource   = string
    failure_policy = optional(object({
      retry = bool
    }))
  })
  default = null
}

variable "environment_variables" {
  description = "Environment variables"
  type        = map(string)
  default     = {}
}

variable "timeout" {
  description = "Function timeout in seconds"
  type        = number
  default     = 60
}

variable "available_memory_mb" {
  description = "Memory available for function (MB)"
  type        = number
  default     = 256
}

variable "max_instances" {
  description = "Maximum number of function instances"
  type        = number
  default     = 10
}

variable "min_instances" {
  description = "Minimum number of function instances"
  type        = number
  default     = 0
}

variable "ingress_settings" {
  description = "Ingress settings (ALLOW_ALL, ALLOW_INTERNAL_ONLY, ALLOW_INTERNAL_AND_GCLB)"
  type        = string
  default     = "ALLOW_ALL"
}

variable "labels" {
  description = "Labels to apply to the function"
  type        = map(string)
  default = {
    managed_by = "terraform"
  }
}

variable "service_account_email" {
  description = "Service account email for the function"
  type        = string
  default     = null
}

