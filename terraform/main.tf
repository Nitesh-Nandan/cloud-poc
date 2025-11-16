# Terraform Configuration for Personal GCP Infrastructure

terraform {
  required_version = ">= 1.0"

  required_providers {
    google = {
      source  = "hashicorp/google"
      version = "~> 5.0"
    }
  }
}

# Configure the Google Cloud Provider
provider "google" {
  project = var.project_id
  region  = var.region
  zone    = var.zone
}

# Enable required APIs
resource "google_project_service" "compute" {
  service            = "compute.googleapis.com"
  disable_on_destroy = false
}

resource "google_project_service" "storage" {
  service            = "storage.googleapis.com"
  disable_on_destroy = false
}

resource "google_project_service" "cloudfunctions" {
  service            = "cloudfunctions.googleapis.com"
  disable_on_destroy = false
}

resource "google_project_service" "run" {
  service            = "run.googleapis.com"
  disable_on_destroy = false
}

resource "google_project_service" "cloudbuild" {
  service            = "cloudbuild.googleapis.com"
  disable_on_destroy = false
}

resource "google_project_service" "firestore" {
  service            = "firestore.googleapis.com"
  disable_on_destroy = false
}

resource "google_project_service" "cloudscheduler" {
  service            = "cloudscheduler.googleapis.com"
  disable_on_destroy = false
}

# Example: Create a free-tier f1-micro VM instance
resource "google_compute_instance" "free_tier_vm" {
  count        = var.create_compute_instance ? 1 : 0
  name         = "${var.environment}-instance"
  machine_type = "f1-micro"
  zone         = var.zone

  tags = ["http-server", "https-server"]

  boot_disk {
    initialize_params {
      image = "debian-cloud/debian-11"
      size  = 30 # Free tier includes 30 GB
      type  = "pd-standard"
    }
  }

  network_interface {
    network = "default"

    access_config {
      # Ephemeral public IP
    }
  }

  metadata = {
    environment = var.environment
    managed_by  = "terraform"
  }

  metadata_startup_script = <<-EOF
    #!/bin/bash
    apt-get update
    apt-get install -y nginx
    echo "Hello from Terraform!" > /var/www/html/index.html
    systemctl start nginx
    systemctl enable nginx
  EOF

  # Recommended: Use least privilege service account
  service_account {
    scopes = ["cloud-platform"]
  }

  labels = {
    environment = var.environment
    managed_by  = "terraform"
  }
}

# Example: Create a storage bucket for static website hosting
resource "google_storage_bucket" "static_website" {
  count    = var.create_storage_bucket ? 1 : 0
  name     = "${var.project_id}-static-website"
  location = "US"

  # Enable website hosting
  website {
    main_page_suffix = "index.html"
    not_found_page   = "404.html"
  }

  # Public access
  uniform_bucket_level_access = true

  labels = {
    environment = var.environment
    purpose     = "static-website"
    managed_by  = "terraform"
  }

  # Optional: Lifecycle rules to manage costs
  lifecycle_rule {
    condition {
      age = 90 # days
    }
    action {
      type = "Delete"
    }
  }
}

# Make bucket public (for static website)
resource "google_storage_bucket_iam_member" "public_access" {
  count  = var.create_storage_bucket ? 1 : 0
  bucket = google_storage_bucket.static_website[0].name
  role   = "roles/storage.objectViewer"
  member = "allUsers"
}

# Example: Upload a sample index.html
resource "google_storage_bucket_object" "index_html" {
  count   = var.create_storage_bucket ? 1 : 0
  name    = "index.html"
  bucket  = google_storage_bucket.static_website[0].name
  content = <<-EOF
    <!DOCTYPE html>
    <html>
    <head>
      <title>My GCP Static Website</title>
      <style>
        body {
          font-family: Arial, sans-serif;
          max-width: 800px;
          margin: 50px auto;
          padding: 20px;
          background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
          color: white;
        }
        .container {
          background: rgba(255, 255, 255, 0.1);
          padding: 40px;
          border-radius: 10px;
          backdrop-filter: blur(10px);
        }
        h1 { margin-top: 0; }
      </style>
    </head>
    <body>
      <div class="container">
        <h1>🚀 Welcome to My GCP Static Website!</h1>
        <p>This website is hosted on Google Cloud Storage and managed with Terraform.</p>
        <p><strong>Project:</strong> ${var.project_id}</p>
        <p><strong>Environment:</strong> ${var.environment}</p>
        <p><strong>Deployed with:</strong> Terraform Infrastructure as Code</p>
      </div>
    </body>
    </html>
  EOF

  content_type = "text/html"
}

# Example: Firewall rule to allow HTTP traffic to VM
resource "google_compute_firewall" "allow_http" {
  count   = var.create_compute_instance ? 1 : 0
  name    = "${var.environment}-allow-http"
  network = "default"

  allow {
    protocol = "tcp"
    ports    = ["80"]
  }

  source_ranges = ["0.0.0.0/0"]
  target_tags   = ["http-server"]
}

# Example: Firewall rule to allow HTTPS traffic to VM
resource "google_compute_firewall" "allow_https" {
  count   = var.create_compute_instance ? 1 : 0
  name    = "${var.environment}-allow-https"
  network = "default"

  allow {
    protocol = "tcp"
    ports    = ["443"]
  }

  source_ranges = ["0.0.0.0/0"]
  target_tags   = ["https-server"]
}

