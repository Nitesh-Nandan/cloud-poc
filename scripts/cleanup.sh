#!/bin/bash

# Cleanup Script for GCP Resources
# This script helps you clean up resources created by Terraform

set -e

echo "🧹 GCP Resource Cleanup Script"
echo "=============================="
echo ""

RED='\033[0;31m'
YELLOW='\033[1;33m'
NC='\033[0m'

print_warning() {
    echo -e "${YELLOW}⚠ $1${NC}"
}

print_error() {
    echo -e "${RED}✗ $1${NC}"
}

echo "This script will help you clean up GCP resources."
echo ""

print_warning "WARNING: This will destroy resources and may result in data loss!"
echo ""

read -p "Do you want to continue? (yes/no): " CONFIRM

if [ "$CONFIRM" != "yes" ]; then
    echo "Cleanup cancelled."
    exit 0
fi

echo ""
echo "Select cleanup option:"
echo "1) Destroy all Terraform-managed resources"
echo "2) List all resources (no deletion)"
echo "3) Delete specific resource types"
echo "4) Complete project cleanup"
echo ""

read -p "Enter option (1-4): " OPTION

case $OPTION in
    1)
        echo ""
        echo "Destroying all Terraform-managed resources..."
        cd terraform
        terraform destroy
        cd ..
        echo "✓ Terraform resources destroyed"
        ;;
    2)
        echo ""
        echo "Listing resources..."
        echo ""
        echo "=== Compute Instances ==="
        gcloud compute instances list
        echo ""
        echo "=== Storage Buckets ==="
        gcloud storage buckets list
        echo ""
        echo "=== Cloud Functions ==="
        gcloud functions list
        echo ""
        echo "=== Cloud Run Services ==="
        gcloud run services list
        ;;
    3)
        echo ""
        echo "Select resource type to delete:"
        echo "a) Compute Engine instances"
        echo "b) Storage buckets"
        echo "c) Cloud Functions"
        echo "d) Cloud Run services"
        echo ""
        read -p "Enter option (a-d): " RESOURCE_TYPE
        
        case $RESOURCE_TYPE in
            a)
                gcloud compute instances list
                read -p "Enter instance name to delete: " INSTANCE_NAME
                read -p "Enter zone: " ZONE
                gcloud compute instances delete "$INSTANCE_NAME" --zone="$ZONE"
                ;;
            b)
                gcloud storage buckets list
                read -p "Enter bucket name to delete: " BUCKET_NAME
                print_warning "This will delete all objects in the bucket!"
                read -p "Are you sure? (yes/no): " CONFIRM_BUCKET
                if [ "$CONFIRM_BUCKET" = "yes" ]; then
                    gcloud storage rm -r "gs://$BUCKET_NAME"
                fi
                ;;
            c)
                gcloud functions list
                read -p "Enter function name to delete: " FUNCTION_NAME
                read -p "Enter region: " REGION
                gcloud functions delete "$FUNCTION_NAME" --region="$REGION"
                ;;
            d)
                gcloud run services list
                read -p "Enter service name to delete: " SERVICE_NAME
                read -p "Enter region: " REGION
                gcloud run services delete "$SERVICE_NAME" --region="$REGION"
                ;;
        esac
        ;;
    4)
        print_error "WARNING: This will delete the entire project and all resources!"
        read -p "Enter project ID to confirm: " PROJECT_ID
        CURRENT_PROJECT=$(gcloud config get-value project)
        
        if [ "$PROJECT_ID" = "$CURRENT_PROJECT" ]; then
            print_warning "Deleting project: $PROJECT_ID"
            read -p "Type 'DELETE' to confirm: " FINAL_CONFIRM
            
            if [ "$FINAL_CONFIRM" = "DELETE" ]; then
                gcloud projects delete "$PROJECT_ID"
                echo "✓ Project scheduled for deletion"
            else
                echo "Deletion cancelled"
            fi
        else
            print_error "Project ID doesn't match current project"
        fi
        ;;
    *)
        echo "Invalid option"
        exit 1
        ;;
esac

echo ""
echo "Cleanup complete!"
echo ""
echo "Remember to:"
echo "  - Check Cloud Console to verify resource deletion"
echo "  - Review billing to ensure charges have stopped"
echo "  - Clean up local Terraform state if needed"

