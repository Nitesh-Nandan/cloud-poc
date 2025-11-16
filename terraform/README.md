# Terraform Configuration for GCP

This directory contains Terraform configurations for managing GCP infrastructure.

## 🚀 Quick Start

### 1. Prerequisites

- **Terraform**: Install from [terraform.io](https://www.terraform.io/downloads)
- **gcloud CLI**: Install from [cloud.google.com/sdk](https://cloud.google.com/sdk/docs/install)
- **GCP Project**: Create a project in [GCP Console](https://console.cloud.google.com)

### 2. Initial Setup

```bash
# Authenticate with GCP
gcloud auth login
gcloud auth application-default login

# Set your project
gcloud config set project YOUR-PROJECT-ID

# Enable required APIs
gcloud services enable compute.googleapis.com
gcloud services enable storage.googleapis.com
gcloud services enable cloudfunctions.googleapis.com
gcloud services enable run.googleapis.com
gcloud services enable cloudbuild.googleapis.com
gcloud services enable firestore.googleapis.com
```

### 3. Configure Variables

```bash
# Copy example file
cp terraform.tfvars.example terraform.tfvars

# Edit with your values
nano terraform.tfvars
```

### 4. Deploy Infrastructure

```bash
# Initialize Terraform
terraform init

# Preview changes
terraform plan

# Apply changes
terraform apply
```

## 📂 File Structure

```
terraform/
├── main.tf                   # Main configuration
├── variables.tf              # Variable definitions
├── outputs.tf                # Output definitions
├── versions.tf               # Provider version constraints
├── terraform.tfvars.example  # Example variable values
├── terraform.tfvars          # Your variable values (gitignored)
├── backend.tf               # Remote state configuration
├── README.md                # This file
└── modules/                 # Reusable modules
    ├── compute-instance/    # VM instances
    ├── cloud-storage/       # Storage buckets
    ├── cloud-function/      # Cloud Functions
    ├── cloud-run/           # Cloud Run services
    └── networking/          # VPC and networking
```

## 🔧 Configuration Files

### main.tf
Contains the main infrastructure resources:
- Project configuration
- API enablement
- Core resources

### variables.tf
Defines all input variables with:
- Type constraints
- Descriptions
- Default values (where appropriate)

### outputs.tf
Exports important information:
- Resource IDs
- URLs
- Connection strings

### versions.tf
Specifies:
- Required Terraform version
- Provider versions
- Provider configuration

## 🎛️ Key Variables

| Variable | Description | Default | Required |
|----------|-------------|---------|----------|
| `project_id` | GCP project ID | - | Yes |
| `region` | GCP region | `us-central1` | No |
| `zone` | GCP zone | `us-central1-a` | No |
| `environment` | Environment name | `dev` | No |

## 📦 Modules

### Compute Instance Module
Creates Compute Engine VM instances.

```hcl
module "web_server" {
  source = "./modules/compute-instance"
  
  project_id    = var.project_id
  instance_name = "web-server"
  machine_type  = "f1-micro"
  zone          = var.zone
}
```

### Cloud Storage Module
Creates and configures storage buckets.

```hcl
module "static_website" {
  source = "./modules/cloud-storage"
  
  project_id  = var.project_id
  bucket_name = "${var.project_id}-website"
  location    = "US"
  website     = true
}
```

### Cloud Function Module
Deploys serverless functions.

```hcl
module "api_function" {
  source = "./modules/cloud-function"
  
  project_id    = var.project_id
  function_name = "api-handler"
  runtime       = "python39"
  source_dir    = "../functions/api"
}
```

### Cloud Run Module
Deploys containerized applications.

```hcl
module "web_app" {
  source = "./modules/cloud-run"
  
  project_id   = var.project_id
  service_name = "web-app"
  image        = "gcr.io/${var.project_id}/web-app:latest"
  region       = var.region
}
```

## 🔐 Authentication

### For Development (Recommended)
```bash
gcloud auth application-default login
```

### For Production
Use a service account with minimal permissions:

```bash
# Create service account
gcloud iam service-accounts create terraform-sa \
  --display-name="Terraform Service Account"

# Grant necessary roles
gcloud projects add-iam-policy-binding PROJECT_ID \
  --member="serviceAccount:terraform-sa@PROJECT_ID.iam.gserviceaccount.com" \
  --role="roles/editor"

# Create and download key
gcloud iam service-accounts keys create key.json \
  --iam-account=terraform-sa@PROJECT_ID.iam.gserviceaccount.com

# Use the key
export GOOGLE_APPLICATION_CREDENTIALS="$(pwd)/key.json"
```

## 🗄️ Remote State (Optional but Recommended)

For team collaboration or multiple machines:

```bash
# Create state bucket
gsutil mb gs://YOUR-PROJECT-ID-terraform-state

# Enable versioning
gsutil versioning set on gs://YOUR-PROJECT-ID-terraform-state

# Configure in backend.tf
terraform {
  backend "gcs" {
    bucket = "YOUR-PROJECT-ID-terraform-state"
    prefix = "terraform/state"
  }
}

# Re-initialize
terraform init -migrate-state
```

## 📋 Common Commands

### Initialize
```bash
terraform init              # Initialize working directory
terraform init -upgrade     # Upgrade providers
```

### Plan & Apply
```bash
terraform plan              # Preview changes
terraform plan -out=tfplan  # Save plan
terraform apply             # Apply changes
terraform apply tfplan      # Apply saved plan
terraform apply -auto-approve  # Skip confirmation
```

### Inspect
```bash
terraform show              # Show current state
terraform state list        # List resources
terraform output            # Show outputs
terraform validate          # Validate configuration
terraform fmt               # Format code
```

### Destroy
```bash
terraform destroy           # Destroy all resources
terraform destroy -target=RESOURCE  # Destroy specific resource
```

## 🎯 Example Workflows

### Deploy New Resource
```bash
# 1. Edit configuration
nano main.tf

# 2. Format code
terraform fmt

# 3. Validate
terraform validate

# 4. Plan
terraform plan

# 5. Apply
terraform apply
```

### Update Existing Resource
```bash
# 1. Modify configuration
# 2. Check what will change
terraform plan

# 3. Apply changes
terraform apply
```

### Clean Up Resources
```bash
# Remove all infrastructure
terraform destroy

# Or remove specific resources
terraform destroy -target=module.web_server
```

## 🛡️ Best Practices

### 1. Version Control
```bash
# Commit infrastructure code
git add *.tf
git commit -m "Add storage bucket configuration"
git push
```

### 2. Use .gitignore
```
.terraform/
*.tfstate
*.tfstate.*
.terraform.lock.hcl
terraform.tfvars
*.json
```

### 3. Plan Before Apply
Always run `terraform plan` before `terraform apply` to preview changes.

### 4. Use Modules
Break complex configurations into reusable modules.

### 5. Tag Resources
```hcl
labels = {
  environment = var.environment
  managed_by  = "terraform"
  project     = "personal"
}
```

### 6. Use Variables
Never hardcode values - use variables instead.

### 7. Document Changes
Add comments to explain complex configurations.

## 🔍 Troubleshooting

### Provider Issues
```bash
# Remove and reinstall providers
rm -rf .terraform
terraform init
```

### State Lock
```bash
# Force unlock (use carefully)
terraform force-unlock LOCK_ID
```

### API Not Enabled
```bash
# Enable required API
gcloud services enable SERVICE_NAME.googleapis.com
```

### Permission Denied
```bash
# Check authentication
gcloud auth application-default login

# Verify project
gcloud config get-value project
```

## 📚 Resources

- [Terraform GCP Provider Documentation](https://registry.terraform.io/providers/hashicorp/google/latest/docs)
- [GCP Terraform Modules](https://github.com/terraform-google-modules)
- [Terraform Best Practices](https://www.terraform.io/docs/cloud/guides/recommended-practices/index.html)

## 🆘 Getting Help

1. Check [Terraform GCP Provider Issues](https://github.com/hashicorp/terraform-provider-google/issues)
2. Search [Stack Overflow](https://stackoverflow.com/questions/tagged/terraform+google-cloud-platform)
3. Read [GCP Documentation](https://cloud.google.com/docs)
4. Ask in [Terraform Community Forum](https://discuss.hashicorp.com/c/terraform-core)

---

**Next Steps**: Start with the main configuration and deploy your first resource!

