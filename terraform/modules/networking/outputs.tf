output "network_name" {
  description = "Name of the VPC network"
  value       = google_compute_network.vpc.name
}

output "network_id" {
  description = "ID of the VPC network"
  value       = google_compute_network.vpc.id
}

output "network_self_link" {
  description = "Self link of the VPC network"
  value       = google_compute_network.vpc.self_link
}

output "subnet_names" {
  description = "Names of the subnets"
  value       = [for subnet in google_compute_subnetwork.subnet : subnet.name]
}

output "subnet_ids" {
  description = "IDs of the subnets"
  value       = [for subnet in google_compute_subnetwork.subnet : subnet.id]
}

output "subnet_self_links" {
  description = "Self links of the subnets"
  value       = [for subnet in google_compute_subnetwork.subnet : subnet.self_link]
}

output "firewall_rule_names" {
  description = "Names of the firewall rules"
  value       = [for rule in google_compute_firewall.rules : rule.name]
}

