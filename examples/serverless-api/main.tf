# Create bucket for function source code
resource "google_storage_bucket" "function_bucket" {
  name     = "${var.project_id}-function-source"
  location = "US"
  
  uniform_bucket_level_access = true
  
  labels = {
    purpose    = "cloud-functions"
    example    = "true"
    managed_by = "terraform"
  }
}

# Package function code
data "archive_file" "function_source" {
  type        = "zip"
  source_dir  = "${path.module}/function"
  output_path = "${path.module}/function.zip"
}

# Upload function code
resource "google_storage_bucket_object" "function_zip" {
  name   = "function-${data.archive_file.function_source.output_md5}.zip"
  bucket = google_storage_bucket.function_bucket.name
  source = data.archive_file.function_source.output_path
}

# Enable Firestore API
resource "google_project_service" "firestore" {
  service            = "firestore.googleapis.com"
  disable_on_destroy = false
}

# Create Firestore database
resource "google_firestore_database" "database" {
  name        = "(default)"
  location_id = "us-central"
  type        = "FIRESTORE_NATIVE"
  
  depends_on = [google_project_service.firestore]
}

# Deploy Cloud Function
module "api_function" {
  source = "../../terraform/modules/cloud-function"
  
  project_id    = var.project_id
  function_name = "items-api"
  region        = "us-central1"
  
  runtime     = "python39"
  entry_point = "main"
  
  source_archive_bucket = google_storage_bucket.function_bucket.name
  source_archive_object = google_storage_bucket_object.function_zip.name
  
  trigger_http          = true
  available_memory_mb   = 256
  timeout               = 60
  
  environment_variables = {
    PROJECT_ID = var.project_id
  }
  
  depends_on = [google_firestore_database.database]
}

