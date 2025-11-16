variable "project_id" {
  description = "The GCP project ID"
  type        = string
}

variable "instance_name" {
  description = "Name of the compute instance"
  type        = string
}

variable "machine_type" {
  description = "Machine type for the instance"
  type        = string
  default     = "f1-micro"
}

variable "zone" {
  description = "The GCP zone"
  type        = string
  default     = "us-central1-a"
}

variable "image" {
  description = "Boot disk image"
  type        = string
  default     = "debian-cloud/debian-11"
}

variable "disk_size" {
  description = "Boot disk size in GB"
  type        = number
  default     = 30
}

variable "disk_type" {
  description = "Boot disk type"
  type        = string
  default     = "pd-standard"
}

variable "network" {
  description = "Network to attach to"
  type        = string
  default     = "default"
}

variable "tags" {
  description = "Network tags"
  type        = list(string)
  default     = []
}

variable "startup_script" {
  description = "Startup script to run on instance creation"
  type        = string
  default     = ""
}

variable "labels" {
  description = "Labels to apply to the instance"
  type        = map(string)
  default = {
    managed_by = "terraform"
  }
}

variable "metadata" {
  description = "Metadata to apply to the instance"
  type        = map(string)
  default     = {}
}

variable "service_account_scopes" {
  description = "Service account scopes"
  type        = list(string)
  default     = ["cloud-platform"]
}

variable "enable_public_ip" {
  description = "Whether to assign a public IP"
  type        = bool
  default     = true
}

