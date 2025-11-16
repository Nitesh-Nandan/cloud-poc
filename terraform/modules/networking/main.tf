resource "google_compute_network" "vpc" {
  name                    = var.network_name
  auto_create_subnetworks = var.auto_create_subnetworks
  routing_mode            = var.routing_mode
  project                 = var.project_id
}

resource "google_compute_subnetwork" "subnet" {
  for_each = { for subnet in var.subnets : subnet.subnet_name => subnet }

  name          = each.value.subnet_name
  ip_cidr_range = each.value.subnet_ip
  region        = each.value.subnet_region
  network       = google_compute_network.vpc.id
  project       = var.project_id

  private_ip_google_access = each.value.subnet_private_access

  dynamic "log_config" {
    for_each = each.value.subnet_flow_logs ? [1] : []
    content {
      aggregation_interval = each.value.subnet_flow_logs_interval
      flow_sampling        = each.value.subnet_flow_logs_sampling
      metadata             = "INCLUDE_ALL_METADATA"
    }
  }
}

resource "google_compute_firewall" "rules" {
  for_each = { for rule in var.firewall_rules : rule.name => rule }

  name        = each.value.name
  description = each.value.description
  network     = google_compute_network.vpc.name
  project     = var.project_id

  direction     = each.value.direction
  priority      = each.value.priority
  source_ranges = each.value.source_ranges
  target_tags   = each.value.target_tags

  dynamic "allow" {
    for_each = each.value.allow
    content {
      protocol = allow.value.protocol
      ports    = allow.value.ports
    }
  }

  dynamic "deny" {
    for_each = each.value.deny
    content {
      protocol = deny.value.protocol
      ports    = deny.value.ports
    }
  }
}

# Cloud Router for NAT
resource "google_compute_router" "router" {
  count   = var.create_nat ? 1 : 0
  name    = "${var.network_name}-router"
  region  = var.nat_region
  network = google_compute_network.vpc.id
  project = var.project_id
}

# Cloud NAT
resource "google_compute_router_nat" "nat" {
  count  = var.create_nat ? 1 : 0
  name   = "${var.network_name}-nat"
  router = google_compute_router.router[0].name
  region = var.nat_region

  nat_ip_allocate_option             = "AUTO_ONLY"
  source_subnetwork_ip_ranges_to_nat = "ALL_SUBNETWORKS_ALL_IP_RANGES"

  log_config {
    enable = true
    filter = "ERRORS_ONLY"
  }
}

