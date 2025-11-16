output "service_name" {
  description = "Name of the Cloud Run service"
  value       = google_cloud_run_service.service.name
}

output "service_url" {
  description = "HTTPS URL of the service"
  value       = google_cloud_run_service.service.status[0].url
}

output "service_id" {
  description = "ID of the service"
  value       = google_cloud_run_service.service.id
}

output "service_status" {
  description = "Status of the service"
  value = {
    url                = google_cloud_run_service.service.status[0].url
    latest_ready_revision = try(google_cloud_run_service.service.status[0].latest_ready_revision_name, "")
    latest_created_revision = try(google_cloud_run_service.service.status[0].latest_created_revision_name, "")
  }
}

