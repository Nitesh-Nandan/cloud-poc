output "function_name" {
  description = "Name of the Cloud Function"
  value       = google_cloudfunctions_function.function.name
}

output "function_url" {
  description = "HTTP URL of the function (if HTTP trigger enabled)"
  value       = var.trigger_http ? google_cloudfunctions_function.function.https_trigger_url : null
}

output "function_region" {
  description = "Region of the function"
  value       = google_cloudfunctions_function.function.region
}

output "function_status" {
  description = "Status of the function"
  value       = google_cloudfunctions_function.function.status
}

