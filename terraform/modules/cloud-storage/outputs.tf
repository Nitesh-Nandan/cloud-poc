output "bucket_name" {
  description = "Name of the bucket"
  value       = google_storage_bucket.bucket.name
}

output "bucket_url" {
  description = "URL of the bucket"
  value       = google_storage_bucket.bucket.url
}

output "bucket_self_link" {
  description = "Self link of the bucket"
  value       = google_storage_bucket.bucket.self_link
}

output "bucket_location" {
  description = "Location of the bucket"
  value       = google_storage_bucket.bucket.location
}

output "website_url" {
  description = "Website URL (if website configuration is enabled)"
  value       = var.website != null ? "https://storage.googleapis.com/${google_storage_bucket.bucket.name}/${var.website.main_page_suffix}" : null
}

