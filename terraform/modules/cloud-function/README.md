# Cloud Function Module

This module creates and deploys Google Cloud Functions.

## Features

- HTTP and event-triggered functions
- Multiple runtime support (Python, Node.js, Go, etc.)
- Environment variables and secrets
- VPC connectivity
- Free tier optimized (2M invocations/month)

## Usage

### HTTP Function
```hcl
module "api_function" {
  source = "./modules/cloud-function"
  
  project_id    = var.project_id
  function_name = "api-handler"
  region        = "us-central1"
  
  runtime     = "python39"
  entry_point = "handle_request"
  
  source_archive_bucket = "my-function-code"
  source_archive_object = "function-source.zip"
  
  trigger_http = true
  
  environment_variables = {
    ENV = "production"
  }
}
```

### Event-Triggered Function
```hcl
module "storage_processor" {
  source = "./modules/cloud-function"
  
  project_id    = var.project_id
  function_name = "process-upload"
  region        = "us-central1"
  
  runtime     = "python39"
  entry_point = "process_file"
  
  source_archive_bucket = "my-function-code"
  source_archive_object = "processor-source.zip"
  
  event_trigger = {
    event_type = "google.storage.object.finalize"
    resource   = "projects/_/buckets/my-upload-bucket"
  }
}
```

## Inputs

| Name | Description | Type | Default | Required |
|------|-------------|------|---------|----------|
| project_id | GCP project ID | string | - | yes |
| function_name | Function name | string | - | yes |
| region | GCP region | string | "us-central1" | no |
| runtime | Runtime environment | string | "python39" | no |
| entry_point | Function entry point | string | - | yes |
| source_archive_bucket | Source code bucket | string | - | yes |
| source_archive_object | Source code object | string | - | yes |
| trigger_http | Enable HTTP trigger | bool | false | no |
| event_trigger | Event trigger config | object | null | no |
| environment_variables | Environment variables | map(string) | {} | no |

## Outputs

| Name | Description |
|------|-------------|
| function_name | Name of the function |
| function_url | HTTP URL of the function |
| function_region | Region of the function |

