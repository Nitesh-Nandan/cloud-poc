# Terraform Basics for GCP

## 🎯 What is Terraform?

Terraform is an **Infrastructure as Code (IaC)** tool that lets you define and manage cloud infrastructure using declarative configuration files. Instead of manually creating resources in the GCP Console, you write code that describes your desired infrastructure.

## 🌟 Why Use Terraform?

### Benefits
1. **Version Control**: Track infrastructure changes in Git
2. **Reproducibility**: Deploy identical environments easily
3. **Automation**: Reduce manual errors
4. **Documentation**: Code serves as documentation
5. **Collaboration**: Team can review infrastructure changes
6. **State Management**: Track what resources exist
7. **Multi-Cloud**: Same tool for GCP, AWS, Azure

### Terraform vs Manual Console
| Manual Console | Terraform |
|---------------|-----------|
| Click through UI | Write configuration |
| Hard to reproduce | Easy to replicate |
| No version history | Full Git history |
| Error-prone | Validated before apply |
| Manual documentation | Self-documenting |

## 🏗️ Core Concepts

### 1. Providers
Providers are plugins that interact with cloud platforms.

```hcl
# Configure the Google Cloud Provider
provider "google" {
  project = "my-project-id"
  region  = "us-central1"
  zone    = "us-central1-a"
}
```

### 2. Resources
Resources are the infrastructure components you want to create.

```hcl
# Create a storage bucket
resource "google_storage_bucket" "example" {
  name     = "my-unique-bucket-name"
  location = "US"
}
```

### 3. Variables
Variables make your configuration reusable and flexible.

```hcl
# Define a variable
variable "project_id" {
  description = "The GCP project ID"
  type        = string
}

# Use the variable
project = var.project_id
```

### 4. Outputs
Outputs display important information after deployment.

```hcl
# Output bucket URL
output "bucket_url" {
  value = google_storage_bucket.example.url
}
```

### 5. State
Terraform tracks your infrastructure in a state file (`terraform.tfstate`).

- **Local State**: Stored on your machine
- **Remote State**: Stored in GCS, enables team collaboration

### 6. Modules
Modules are reusable infrastructure templates.

```hcl
# Use a module
module "vpc" {
  source = "./modules/networking"
  
  network_name = "my-vpc"
  project_id   = var.project_id
}
```

## 🔄 Terraform Workflow

```
┌─────────────┐
│ 1. Write    │  Write .tf configuration files
│    Code     │
└──────┬──────┘
       │
┌──────▼──────┐
│ 2. Init     │  terraform init
│             │  Download provider plugins
└──────┬──────┘
       │
┌──────▼──────┐
│ 3. Plan     │  terraform plan
│             │  Preview changes
└──────┬──────┘
       │
┌──────▼──────┐
│ 4. Apply    │  terraform apply
│             │  Create/update resources
└──────┬──────┘
       │
┌──────▼──────┐
│ 5. Destroy  │  terraform destroy (optional)
│             │  Remove all resources
└─────────────┘
```

## 📝 Basic Commands

### Initialize
```bash
# Initialize Terraform working directory
terraform init

# Upgrade provider plugins
terraform init -upgrade
```

### Plan
```bash
# Preview changes
terraform plan

# Save plan to file
terraform plan -out=tfplan

# Target specific resource
terraform plan -target=google_storage_bucket.example
```

### Apply
```bash
# Apply changes
terraform apply

# Apply without confirmation prompt
terraform apply -auto-approve

# Apply saved plan
terraform apply tfplan
```

### Destroy
```bash
# Destroy all resources
terraform destroy

# Destroy specific resource
terraform destroy -target=google_storage_bucket.example
```

### Other Useful Commands
```bash
# Format code
terraform fmt

# Validate configuration
terraform validate

# Show current state
terraform show

# List resources in state
terraform state list

# Output values
terraform output

# Refresh state
terraform refresh
```

## 📂 File Structure

### Basic Structure
```
terraform/
├── main.tf           # Main configuration
├── variables.tf      # Variable definitions
├── outputs.tf        # Output definitions
├── terraform.tfvars  # Variable values (don't commit if sensitive)
├── versions.tf       # Provider version constraints
└── .terraform/       # Downloaded plugins (auto-generated)
```

### Advanced Structure with Modules
```
terraform/
├── main.tf
├── variables.tf
├── outputs.tf
├── terraform.tfvars
├── versions.tf
├── modules/
│   ├── compute/
│   │   ├── main.tf
│   │   ├── variables.tf
│   │   └── outputs.tf
│   ├── storage/
│   │   ├── main.tf
│   │   ├── variables.tf
│   │   └── outputs.tf
│   └── networking/
│       ├── main.tf
│       ├── variables.tf
│       └── outputs.tf
└── environments/
    ├── dev/
    │   └── terraform.tfvars
    └── prod/
        └── terraform.tfvars
```

## 🔧 GCP-Specific Concepts

### Authentication

#### Option 1: Application Default Credentials (Recommended for Development)
```bash
gcloud auth application-default login
```

#### Option 2: Service Account Key
```hcl
provider "google" {
  credentials = file("service-account-key.json")
  project     = var.project_id
  region      = var.region
}
```

#### Option 3: Environment Variable
```bash
export GOOGLE_APPLICATION_CREDENTIALS="path/to/key.json"
```

### Project Configuration
```hcl
provider "google" {
  project = "my-project-id"
  region  = "us-central1"
  zone    = "us-central1-a"
}

# Enable required APIs
resource "google_project_service" "compute" {
  service = "compute.googleapis.com"
  disable_on_destroy = false
}
```

## 📚 Common GCP Resources

### Compute Engine VM
```hcl
resource "google_compute_instance" "default" {
  name         = "my-instance"
  machine_type = "f1-micro"
  zone         = "us-central1-a"

  boot_disk {
    initialize_params {
      image = "debian-cloud/debian-11"
    }
  }

  network_interface {
    network = "default"
    access_config {
      # Ephemeral IP
    }
  }
}
```

### Cloud Storage Bucket
```hcl
resource "google_storage_bucket" "static_site" {
  name     = "my-static-website-bucket"
  location = "US"
  
  website {
    main_page_suffix = "index.html"
    not_found_page   = "404.html"
  }
}
```

### Cloud Function
```hcl
resource "google_storage_bucket" "function_bucket" {
  name     = "my-function-code"
  location = "US"
}

resource "google_storage_bucket_object" "function_zip" {
  name   = "function-source.zip"
  bucket = google_storage_bucket.function_bucket.name
  source = "function-source.zip"
}

resource "google_cloudfunctions_function" "function" {
  name        = "my-function"
  runtime     = "python39"
  entry_point = "hello_world"

  source_archive_bucket = google_storage_bucket.function_bucket.name
  source_archive_object = google_storage_bucket_object.function_zip.name

  trigger_http = true
}
```

### Firestore Database
```hcl
resource "google_firestore_database" "database" {
  name        = "(default)"
  location_id = "us-central"
  type        = "FIRESTORE_NATIVE"
}
```

## 💡 Best Practices

### 1. Use Variables for Flexibility
```hcl
# Bad
resource "google_compute_instance" "vm" {
  name         = "my-vm"
  machine_type = "f1-micro"
  zone         = "us-central1-a"
}

# Good
variable "instance_name" {
  type = string
}

variable "machine_type" {
  type    = string
  default = "f1-micro"
}

variable "zone" {
  type    = string
  default = "us-central1-a"
}

resource "google_compute_instance" "vm" {
  name         = var.instance_name
  machine_type = var.machine_type
  zone         = var.zone
}
```

### 2. Use Modules for Reusability
```hcl
# Create module once
module "web_server" {
  source = "./modules/compute"
  
  instance_name = "web-server-1"
  machine_type  = "f1-micro"
  zone          = "us-central1-a"
}

# Reuse for multiple instances
module "api_server" {
  source = "./modules/compute"
  
  instance_name = "api-server-1"
  machine_type  = "f1-micro"
  zone          = "us-central1-a"
}
```

### 3. Use Remote State for Teams
```hcl
terraform {
  backend "gcs" {
    bucket = "my-terraform-state-bucket"
    prefix = "terraform/state"
  }
}
```

### 4. Pin Provider Versions
```hcl
terraform {
  required_version = ">= 1.0"
  
  required_providers {
    google = {
      source  = "hashicorp/google"
      version = "~> 5.0"
    }
  }
}
```

### 5. Use Meaningful Names and Tags
```hcl
resource "google_storage_bucket" "data_backup" {
  name     = "${var.project_id}-data-backup"
  location = var.region

  labels = {
    environment = "production"
    purpose     = "backup"
    managed_by  = "terraform"
  }
}
```

### 6. Don't Commit Sensitive Files
Create `.gitignore`:
```
# Terraform files
.terraform/
*.tfstate
*.tfstate.*
terraform.tfvars
.terraform.lock.hcl

# Credentials
*.json
*.pem
```

### 7. Use Data Sources for Existing Resources
```hcl
# Reference existing project
data "google_project" "current" {
  project_id = var.project_id
}

# Use the data
output "project_number" {
  value = data.google_project.current.number
}
```

## 🔍 Debugging Tips

### 1. Enable Detailed Logging
```bash
export TF_LOG=DEBUG
terraform apply
```

### 2. Validate Before Apply
```bash
terraform validate
terraform fmt -check
```

### 3. Use Targeted Operations
```bash
# Only modify specific resource
terraform apply -target=google_storage_bucket.example
```

### 4. Inspect State
```bash
# Show detailed state
terraform show

# Show specific resource
terraform state show google_storage_bucket.example
```

## 📖 Learning Resources

### Official Documentation
- [Terraform GCP Provider](https://registry.terraform.io/providers/hashicorp/google/latest/docs)
- [Terraform Documentation](https://www.terraform.io/docs)
- [GCP Terraform Samples](https://github.com/terraform-google-modules)

### Interactive Learning
- [HashiCorp Learn](https://learn.hashicorp.com/terraform)
- [Google Cloud Skills Boost](https://www.cloudskillsboost.google/)

### Community
- [Terraform GCP Examples](https://github.com/hashicorp/terraform-provider-google/tree/main/examples)
- [r/Terraform](https://www.reddit.com/r/Terraform/)

## 🚀 Next Steps

1. Install Terraform
2. Set up GCP authentication
3. Write your first configuration
4. Deploy a simple resource
5. Explore modules
6. Build real projects!

---

**Remember**: Start simple, iterate often, and always run `terraform plan` before `apply`!

