output "instance_name" {
  description = "Name of the instance"
  value       = google_compute_instance.instance.name
}

output "instance_id" {
  description = "ID of the instance"
  value       = google_compute_instance.instance.instance_id
}

output "external_ip" {
  description = "External IP address"
  value       = var.enable_public_ip ? google_compute_instance.instance.network_interface[0].access_config[0].nat_ip : null
}

output "internal_ip" {
  description = "Internal IP address"
  value       = google_compute_instance.instance.network_interface[0].network_ip
}

output "self_link" {
  description = "Self link of the instance"
  value       = google_compute_instance.instance.self_link
}

output "zone" {
  description = "Zone of the instance"
  value       = google_compute_instance.instance.zone
}

