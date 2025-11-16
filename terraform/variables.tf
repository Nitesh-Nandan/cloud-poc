# Project Configuration
variable "project_id" {
  description = "The GCP project ID"
  type        = string
}

variable "region" {
  description = "The GCP region for resources"
  type        = string
  default     = "us-central1"
}

variable "zone" {
  description = "The GCP zone for resources"
  type        = string
  default     = "us-central1-a"
}

# Environment Configuration
variable "environment" {
  description = "Environment name (dev, staging, prod)"
  type        = string
  default     = "dev"
}

# Feature Flags
variable "create_compute_instance" {
  description = "Whether to create a Compute Engine instance"
  type        = bool
  default     = false
}

variable "create_storage_bucket" {
  description = "Whether to create a storage bucket for static website"
  type        = bool
  default     = true
}

# Compute Configuration
variable "machine_type" {
  description = "Machine type for Compute Engine instance"
  type        = string
  default     = "f1-micro" # Free tier eligible
}

# Storage Configuration
variable "bucket_location" {
  description = "Location for storage bucket"
  type        = string
  default     = "US"
}

# Networking Configuration
variable "allowed_ip_ranges" {
  description = "IP ranges allowed to access resources"
  type        = list(string)
  default     = ["0.0.0.0/0"] # Allow all (consider restricting in production)
}

# Tagging
variable "labels" {
  description = "Labels to apply to all resources"
  type        = map(string)
  default = {
    managed_by = "terraform"
    project    = "personal-cloud"
  }
}

