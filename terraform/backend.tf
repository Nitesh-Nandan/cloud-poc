# Backend Configuration for Remote State
# Uncomment and configure this after creating a GCS bucket for state storage

# terraform {
#   backend "gcs" {
#     bucket = "YOUR-PROJECT-ID-terraform-state"
#     prefix = "terraform/state"
#   }
# }

# To set up remote state:
# 1. Create a bucket for state storage:
#    gsutil mb gs://YOUR-PROJECT-ID-terraform-state
#
# 2. Enable versioning on the bucket:
#    gsutil versioning set on gs://YOUR-PROJECT-ID-terraform-state
#
# 3. Uncomment the configuration above and replace YOUR-PROJECT-ID
#
# 4. Run terraform init -migrate-state to move local state to GCS

