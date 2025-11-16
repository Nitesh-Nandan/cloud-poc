# Cloud Run Module

This module creates and deploys Google Cloud Run services.

## Features

- Container-based serverless applications
- Auto-scaling with free tier support
- HTTPS endpoints
- Environment variables and secrets
- Custom domains support
- Free tier optimized (2M requests/month)

## Usage

### Basic Web Service
```hcl
module "web_app" {
  source = "./modules/cloud-run"
  
  project_id   = var.project_id
  service_name = "web-app"
  region       = "us-central1"
  
  image = "gcr.io/${var.project_id}/web-app:latest"
  
  environment_variables = {
    ENV = "production"
  }
  
  allow_unauthenticated = true
}
```

### Private Service with Authentication
```hcl
module "api_service" {
  source = "./modules/cloud-run"
  
  project_id   = var.project_id
  service_name = "api-service"
  region       = "us-central1"
  
  image = "gcr.io/${var.project_id}/api:latest"
  
  allow_unauthenticated = false
  
  cpu    = "1000m"
  memory = "512Mi"
}
```

## Inputs

| Name | Description | Type | Default | Required |
|------|-------------|------|---------|----------|
| project_id | GCP project ID | string | - | yes |
| service_name | Service name | string | - | yes |
| region | GCP region | string | "us-central1" | no |
| image | Container image | string | - | yes |
| cpu | CPU allocation | string | "1000m" | no |
| memory | Memory allocation | string | "256Mi" | no |
| max_instances | Maximum instances | number | 10 | no |
| timeout | Request timeout | number | 300 | no |
| allow_unauthenticated | Allow public access | bool | false | no |
| environment_variables | Environment variables | map(string) | {} | no |

## Outputs

| Name | Description |
|------|-------------|
| service_name | Name of the service |
| service_url | HTTPS URL of the service |
| service_status | Status of the service |

