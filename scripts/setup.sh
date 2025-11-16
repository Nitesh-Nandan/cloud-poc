#!/bin/bash

# GCP and Terraform Setup Script
# This script helps you set up your development environment for GCP and Terraform

set -e

echo "🚀 GCP + Terraform Setup Script"
echo "================================"
echo ""

# Colors for output
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
NC='\033[0m' # No Color

# Function to print colored output
print_success() {
    echo -e "${GREEN}✓ $1${NC}"
}

print_error() {
    echo -e "${RED}✗ $1${NC}"
}

print_warning() {
    echo -e "${YELLOW}⚠ $1${NC}"
}

print_info() {
    echo -e "ℹ $1"
}

# Check if command exists
command_exists() {
    command -v "$1" >/dev/null 2>&1
}

echo "Step 1: Checking prerequisites..."
echo ""

# Check for gcloud
if command_exists gcloud; then
    print_success "gcloud CLI is installed"
    gcloud version | head -n 1
else
    print_error "gcloud CLI is not installed"
    echo "Please install from: https://cloud.google.com/sdk/docs/install"
    exit 1
fi

# Check for Terraform
if command_exists terraform; then
    print_success "Terraform is installed"
    terraform version | head -n 1
else
    print_error "Terraform is not installed"
    echo "Please install from: https://www.terraform.io/downloads"
    exit 1
fi

# Check for Git
if command_exists git; then
    print_success "Git is installed"
else
    print_warning "Git is not installed (recommended)"
fi

# Check for Docker
if command_exists docker; then
    print_success "Docker is installed"
else
    print_warning "Docker is not installed (needed for Cloud Run projects)"
fi

echo ""
echo "Step 2: GCP Authentication"
echo ""

# Check if already authenticated
if gcloud auth list --filter=status:ACTIVE --format="value(account)" | grep -q "@"; then
    CURRENT_ACCOUNT=$(gcloud auth list --filter=status:ACTIVE --format="value(account)")
    print_success "Already authenticated as: $CURRENT_ACCOUNT"
    read -p "Do you want to re-authenticate? (y/N): " -n 1 -r
    echo
    if [[ $REPLY =~ ^[Yy]$ ]]; then
        gcloud auth login
    fi
else
    print_info "Authenticating with Google Cloud..."
    gcloud auth login
fi

echo ""
echo "Step 3: Application Default Credentials"
echo ""

print_info "Setting up Application Default Credentials for Terraform..."
gcloud auth application-default login

print_success "Application Default Credentials configured"

echo ""
echo "Step 4: GCP Project Configuration"
echo ""

# Check current project
CURRENT_PROJECT=$(gcloud config get-value project 2>/dev/null || echo "none")

if [ "$CURRENT_PROJECT" != "none" ]; then
    print_info "Current project: $CURRENT_PROJECT"
    read -p "Do you want to use this project? (Y/n): " -n 1 -r
    echo
    if [[ ! $REPLY =~ ^[Nn]$ ]]; then
        PROJECT_ID=$CURRENT_PROJECT
    else
        read -p "Enter project ID: " PROJECT_ID
        gcloud config set project "$PROJECT_ID"
    fi
else
    print_warning "No project configured"
    read -p "Enter your GCP project ID (or press Enter to create new): " PROJECT_ID
    
    if [ -z "$PROJECT_ID" ]; then
        read -p "Enter new project ID: " PROJECT_ID
        print_info "Creating project: $PROJECT_ID"
        gcloud projects create "$PROJECT_ID"
    fi
    
    gcloud config set project "$PROJECT_ID"
fi

print_success "Using project: $PROJECT_ID"

echo ""
echo "Step 5: Enable Billing (Required)"
echo ""

print_warning "Billing must be enabled even for free tier usage"
print_info "Please enable billing at: https://console.cloud.google.com/billing/linkedaccount?project=$PROJECT_ID"
read -p "Press Enter when billing is enabled..."

echo ""
echo "Step 6: Enable Required APIs"
echo ""

APIS=(
    "compute.googleapis.com"
    "storage.googleapis.com"
    "cloudfunctions.googleapis.com"
    "run.googleapis.com"
    "cloudbuild.googleapis.com"
    "firestore.googleapis.com"
    "cloudscheduler.googleapis.com"
)

print_info "Enabling APIs (this may take a few minutes)..."

for api in "${APIS[@]}"; do
    echo -n "  Enabling $api... "
    if gcloud services enable "$api" --project="$PROJECT_ID" 2>/dev/null; then
        echo "✓"
    else
        echo "✗"
    fi
done

print_success "APIs enabled"

echo ""
echo "Step 7: Set up Billing Alerts"
echo ""

print_warning "Important: Set up billing alerts to avoid unexpected charges"
print_info "Please set alerts at: https://console.cloud.google.com/billing/budgets?project=$PROJECT_ID"
print_info "Recommended alerts: $0, $1, $5, $10"
read -p "Press Enter when alerts are configured..."

echo ""
echo "Step 8: Configure Terraform"
echo ""

# Create terraform.tfvars if it doesn't exist
cd terraform

if [ ! -f "terraform.tfvars" ]; then
    print_info "Creating terraform.tfvars from example..."
    cp terraform.tfvars.example terraform.tfvars
    
    # Update project_id in terraform.tfvars
    if [[ "$OSTYPE" == "darwin"* ]]; then
        # macOS
        sed -i '' "s/your-gcp-project-id/$PROJECT_ID/" terraform.tfvars
    else
        # Linux
        sed -i "s/your-gcp-project-id/$PROJECT_ID/" terraform.tfvars
    fi
    
    print_success "terraform.tfvars created"
else
    print_warning "terraform.tfvars already exists"
fi

# Initialize Terraform
print_info "Initializing Terraform..."
terraform init

print_success "Terraform initialized"

# Validate configuration
print_info "Validating Terraform configuration..."
if terraform validate; then
    print_success "Terraform configuration is valid"
else
    print_error "Terraform configuration has errors"
fi

cd ..

echo ""
echo "=========================================="
echo "✅ Setup Complete!"
echo "=========================================="
echo ""
echo "📋 Summary:"
echo "  Project ID: $PROJECT_ID"
echo "  Region: us-central1 (free tier)"
echo "  Zone: us-central1-a (free tier)"
echo ""
echo "🚀 Next Steps:"
echo "  1. Review docs/roadmap.md for learning path"
echo "  2. Check docs/project-ideas.md for project inspiration"
echo "  3. Read docs/gcp-free-tier-guide.md to understand limits"
echo "  4. cd terraform && terraform plan to preview infrastructure"
echo "  5. terraform apply to deploy your first resources"
echo ""
echo "📚 Useful Commands:"
echo "  gcloud projects list              - List your projects"
echo "  gcloud services list --enabled    - List enabled APIs"
echo "  gcloud compute instances list     - List VM instances"
echo "  terraform plan                    - Preview changes"
echo "  terraform apply                   - Apply changes"
echo "  terraform destroy                 - Destroy resources"
echo ""
echo "⚠️  Remember:"
echo "  - Monitor your usage regularly"
echo "  - Stay in US regions for free tier"
echo "  - Set up billing alerts"
echo "  - Never commit credentials to Git"
echo ""
print_success "Happy building! 🎉"

