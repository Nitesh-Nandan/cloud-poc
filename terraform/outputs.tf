# Project Information
output "project_id" {
  description = "The GCP project ID"
  value       = var.project_id
}

output "region" {
  description = "The GCP region"
  value       = var.region
}

# Compute Instance Outputs
output "instance_name" {
  description = "Name of the compute instance"
  value       = var.create_compute_instance ? google_compute_instance.free_tier_vm[0].name : null
}

output "instance_external_ip" {
  description = "External IP address of the compute instance"
  value       = var.create_compute_instance ? google_compute_instance.free_tier_vm[0].network_interface[0].access_config[0].nat_ip : null
}

output "instance_internal_ip" {
  description = "Internal IP address of the compute instance"
  value       = var.create_compute_instance ? google_compute_instance.free_tier_vm[0].network_interface[0].network_ip : null
}

output "instance_url" {
  description = "URL to access the instance"
  value       = var.create_compute_instance ? "http://${google_compute_instance.free_tier_vm[0].network_interface[0].access_config[0].nat_ip}" : null
}

# Storage Bucket Outputs
output "bucket_name" {
  description = "Name of the storage bucket"
  value       = var.create_storage_bucket ? google_storage_bucket.static_website[0].name : null
}

output "bucket_url" {
  description = "URL of the storage bucket"
  value       = var.create_storage_bucket ? google_storage_bucket.static_website[0].url : null
}

output "website_url" {
  description = "Public URL of the static website"
  value       = var.create_storage_bucket ? "https://storage.googleapis.com/${google_storage_bucket.static_website[0].name}/index.html" : null
}

# Enabled APIs
output "enabled_apis" {
  description = "List of enabled GCP APIs"
  value = [
    google_project_service.compute.service,
    google_project_service.storage.service,
    google_project_service.cloudfunctions.service,
    google_project_service.run.service,
    google_project_service.cloudbuild.service,
    google_project_service.firestore.service,
    google_project_service.cloudscheduler.service,
  ]
}

# Quick Start Instructions
output "next_steps" {
  description = "Quick start instructions"
  value = var.create_storage_bucket ? <<-EOF
    
    🎉 Infrastructure deployed successfully!
    
    📦 Static Website:
       URL: https://storage.googleapis.com/${google_storage_bucket.static_website[0].name}/index.html
    
    ${var.create_compute_instance ? "🖥️  VM Instance:\n       SSH: gcloud compute ssh ${google_compute_instance.free_tier_vm[0].name} --zone=${var.zone}\n       URL: http://${google_compute_instance.free_tier_vm[0].network_interface[0].access_config[0].nat_ip}\n" : ""}
    📝 Next Steps:
       1. Visit your static website URL
       2. Customize the infrastructure in main.tf
       3. Deploy more resources using modules
       4. Check the examples/ directory for more ideas
    
    🔧 Useful Commands:
       - terraform output: Show all outputs
       - terraform state list: List all resources
       - terraform destroy: Clean up resources
  EOF
  : "Enable resources by setting create_* variables to true"
}

