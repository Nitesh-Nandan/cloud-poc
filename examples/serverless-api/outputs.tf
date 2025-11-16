output "function_url" {
  description = "URL to access the API"
  value       = module.api_function.function_url
}

output "function_name" {
  description = "Name of the Cloud Function"
  value       = module.api_function.function_name
}

output "api_endpoints" {
  description = "Available API endpoints"
  value = <<-EOT
    API Endpoints:
    - GET    ${module.api_function.function_url}/items
    - POST   ${module.api_function.function_url}/items
    - GET    ${module.api_function.function_url}/items/:id
    - PUT    ${module.api_function.function_url}/items/:id
    - DELETE ${module.api_function.function_url}/items/:id
  EOT
}

