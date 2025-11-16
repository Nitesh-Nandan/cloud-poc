# Static Website Example

Deploy a static website to Google Cloud Storage using Terraform.

## 📋 Overview

This example demonstrates how to:
- Create a Cloud Storage bucket
- Configure it for website hosting
- Make it publicly accessible
- Upload website files
- Access via HTTPS

## 🏗️ Architecture

```
User → Cloud Storage (Website) → index.html
                                → assets/
```

## 🚀 Deployment

### 1. Update Configuration

Edit `main.tf` and update the bucket name:

```hcl
bucket_name = "your-unique-bucket-name"
```

### 2. Deploy Infrastructure

```bash
cd examples/static-website
terraform init
terraform plan
terraform apply
```

### 3. Upload Website Files

```bash
# Upload your files
gsutil cp -r public/* gs://your-bucket-name/

# Or use gcloud
gcloud storage cp -r public/* gs://your-bucket-name/
```

### 4. Access Your Website

After deployment, access your site at:
```
https://storage.googleapis.com/your-bucket-name/index.html
```

## 📁 File Structure

```
static-website/
├── main.tf              # Terraform configuration
├── variables.tf         # Variables
├── outputs.tf          # Outputs
├── public/             # Your website files
│   ├── index.html
│   ├── 404.html
│   ├── styles.css
│   └── assets/
└── README.md
```

## 💡 Tips

### Custom Domain
To use a custom domain:
1. Create bucket with domain name
2. Verify domain ownership
3. Add CNAME record to DNS

### HTTPS with Load Balancer
For custom HTTPS:
1. Set up Cloud Load Balancer
2. Add SSL certificate
3. Point to backend bucket

### CDN
Enable Cloud CDN for faster delivery:
```hcl
# Add to main.tf
resource "google_compute_backend_bucket" "website" {
  name        = "website-backend"
  bucket_name = google_storage_bucket.website.name
  enable_cdn  = true
}
```

## 🧹 Cleanup

```bash
terraform destroy
```

## 📚 Learn More

- [Cloud Storage Website Hosting](https://cloud.google.com/storage/docs/hosting-static-website)
- [Custom Domains](https://cloud.google.com/storage/docs/hosting-static-website#custom-domain)

