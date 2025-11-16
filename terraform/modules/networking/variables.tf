variable "project_id" {
  description = "The GCP project ID"
  type        = string
}

variable "network_name" {
  description = "Name of the VPC network"
  type        = string
}

variable "auto_create_subnetworks" {
  description = "Auto create subnetworks"
  type        = bool
  default     = false
}

variable "routing_mode" {
  description = "Network routing mode (REGIONAL or GLOBAL)"
  type        = string
  default     = "REGIONAL"
}

variable "subnets" {
  description = "List of subnets"
  type = list(object({
    subnet_name               = string
    subnet_region             = string
    subnet_ip                 = string
    subnet_private_access     = optional(bool, true)
    subnet_flow_logs          = optional(bool, false)
    subnet_flow_logs_interval = optional(string, "INTERVAL_5_SEC")
    subnet_flow_logs_sampling = optional(number, 0.5)
  }))
  default = []
}

variable "firewall_rules" {
  description = "List of firewall rules"
  type = list(object({
    name          = string
    description   = optional(string, "")
    direction     = optional(string, "INGRESS")
    priority      = optional(number, 1000)
    source_ranges = optional(list(string), [])
    target_tags   = optional(list(string), [])
    allow = list(object({
      protocol = string
      ports    = optional(list(string), [])
    }))
    deny = optional(list(object({
      protocol = string
      ports    = optional(list(string), [])
    })), [])
  }))
  default = []
}

variable "create_nat" {
  description = "Create Cloud NAT for private instance internet access"
  type        = bool
  default     = false
}

variable "nat_region" {
  description = "Region for Cloud NAT"
  type        = string
  default     = "us-central1"
}

