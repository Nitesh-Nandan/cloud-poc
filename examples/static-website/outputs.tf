output "website_url" {
  description = "URL to access the website"
  value       = "https://storage.googleapis.com/${module.static_website.bucket_name}/index.html"
}

output "bucket_name" {
  description = "Name of the storage bucket"
  value       = module.static_website.bucket_name
}

