# Cloud Storage Module

This module creates and configures Google Cloud Storage buckets.

## Features

- Standard and website-enabled buckets
- Public or private access control
- Lifecycle management
- CORS configuration
- Versioning support
- Free tier optimized (5 GB/month)

## Usage

### Static Website Hosting
```hcl
module "static_website" {
  source = "./modules/cloud-storage"
  
  project_id  = var.project_id
  bucket_name = "my-static-website"
  location    = "US"
  
  website = {
    main_page_suffix = "index.html"
    not_found_page   = "404.html"
  }
  
  public_access = true
}
```

### Private Storage Bucket
```hcl
module "backup_storage" {
  source = "./modules/cloud-storage"
  
  project_id  = var.project_id
  bucket_name = "my-backup-bucket"
  location    = "US"
  
  versioning = true
  
  lifecycle_rules = [{
    action = {
      type = "Delete"
    }
    condition = {
      age = 90
    }
  }]
}
```

## Inputs

| Name | Description | Type | Default | Required |
|------|-------------|------|---------|----------|
| project_id | GCP project ID | string | - | yes |
| bucket_name | Bucket name (globally unique) | string | - | yes |
| location | Bucket location | string | "US" | no |
| storage_class | Storage class | string | "STANDARD" | no |
| versioning | Enable versioning | bool | false | no |
| public_access | Enable public access | bool | false | no |
| website | Website configuration | object | null | no |
| cors | CORS configuration | list | [] | no |
| lifecycle_rules | Lifecycle rules | list | [] | no |

## Outputs

| Name | Description |
|------|-------------|
| bucket_name | Name of the bucket |
| bucket_url | URL of the bucket |
| bucket_self_link | Self link of the bucket |

