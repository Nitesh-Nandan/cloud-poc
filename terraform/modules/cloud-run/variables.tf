variable "project_id" {
  description = "The GCP project ID"
  type        = string
}

variable "service_name" {
  description = "Name of the Cloud Run service"
  type        = string
}

variable "region" {
  description = "GCP region"
  type        = string
  default     = "us-central1"
}

variable "image" {
  description = "Container image to deploy"
  type        = string
}

variable "cpu" {
  description = "CPU allocation (e.g., 1000m = 1 vCPU)"
  type        = string
  default     = "1000m"
}

variable "memory" {
  description = "Memory allocation (e.g., 256Mi, 512Mi)"
  type        = string
  default     = "256Mi"
}

variable "max_instances" {
  description = "Maximum number of container instances"
  type        = number
  default     = 10
}

variable "min_instances" {
  description = "Minimum number of container instances (0 for scale to zero)"
  type        = number
  default     = 0
}

variable "timeout" {
  description = "Request timeout in seconds"
  type        = number
  default     = 300
}

variable "port" {
  description = "Container port"
  type        = number
  default     = 8080
}

variable "concurrency" {
  description = "Maximum concurrent requests per container"
  type        = number
  default     = 80
}

variable "allow_unauthenticated" {
  description = "Allow unauthenticated requests (public access)"
  type        = bool
  default     = false
}

variable "environment_variables" {
  description = "Environment variables"
  type        = map(string)
  default     = {}
}

variable "secrets" {
  description = "Secret environment variables from Secret Manager"
  type = map(object({
    secret_name = string
    version     = string
  }))
  default = {}
}

variable "labels" {
  description = "Labels to apply to the service"
  type        = map(string)
  default = {
    managed_by = "terraform"
  }
}

variable "service_account_email" {
  description = "Service account email for the service"
  type        = string
  default     = null
}

variable "ingress" {
  description = "Ingress settings (all, internal, internal-and-cloud-load-balancing)"
  type        = string
  default     = "all"
}

