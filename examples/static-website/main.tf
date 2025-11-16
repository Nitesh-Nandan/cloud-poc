module "static_website" {
  source = "../../terraform/modules/cloud-storage"
  
  project_id  = var.project_id
  bucket_name = "${var.project_id}-static-website"
  location    = "US"
  
  website = {
    main_page_suffix = "index.html"
    not_found_page   = "404.html"
  }
  
  public_access = true
  
  labels = {
    purpose    = "static-website"
    example    = "true"
    managed_by = "terraform"
  }
}

# Upload sample files
resource "google_storage_bucket_object" "index" {
  name         = "index.html"
  bucket       = module.static_website.bucket_name
  content_type = "text/html"
  source       = "${path.module}/public/index.html"
}

resource "google_storage_bucket_object" "not_found" {
  name         = "404.html"
  bucket       = module.static_website.bucket_name
  content_type = "text/html"
  source       = "${path.module}/public/404.html"
}

resource "google_storage_bucket_object" "styles" {
  name         = "styles.css"
  bucket       = module.static_website.bucket_name
  content_type = "text/css"
  source       = "${path.module}/public/styles.css"
}

