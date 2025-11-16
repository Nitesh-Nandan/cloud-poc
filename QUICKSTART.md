# 🚀 Quick Start Guide

Get started with Google Cloud Platform and Terraform in minutes!

## 📦 What You Get

This POC includes:
- ✅ Complete Terraform infrastructure code
- ✅ Reusable modules for common GCP services
- ✅ Working examples (static website, API)
- ✅ Comprehensive documentation
- ✅ Setup and cleanup scripts
- ✅ 12-week learning roadmap

## ⚡ Quick Start (5 Minutes)

### 1. Prerequisites

```bash
# Check if you have the required tools
gcloud --version    # Install from cloud.google.com/sdk
terraform --version # Install from terraform.io/downloads
```

### 2. Run Setup Script

```bash
cd cloud-poc
chmod +x scripts/setup.sh
./scripts/setup.sh
```

The script will:
- Authenticate with GCP
- Create/configure project
- Enable required APIs
- Set up Terraform

### 3. Deploy Your First Infrastructure

```bash
cd terraform
terraform plan
terraform apply
```

### 4. Access Your Website

After deployment, Terraform will output the URL to your static website!

## 📚 What to Read Next

### For Beginners
1. [GCP Free Tier Guide](docs/gcp-free-tier-guide.md) - Understand what's free
2. [Terraform Basics](docs/terraform-basics.md) - Learn Infrastructure as Code
3. [Implementation Roadmap](docs/roadmap.md) - Week-by-week learning plan

### For Project Ideas
1. [Project Ideas](docs/project-ideas.md) - 22 project suggestions
2. [Examples](examples/) - Working code samples

## 🎯 Popular Use Cases

### Host a Website
```bash
cd examples/static-website
terraform init
terraform apply
```

### Build an API
```bash
cd examples/serverless-api
terraform init
terraform apply
```

### Deploy a VM
Edit `terraform/main.tf`:
```hcl
create_compute_instance = true
```
Then run `terraform apply`

## 💡 Key Concepts

### GCP Free Tier
- ✅ 1 f1-micro VM (US regions)
- ✅ 5 GB Cloud Storage
- ✅ 2M Cloud Function invocations
- ✅ 2M Cloud Run requests
- ✅ 1 TB BigQuery queries
- ✅ No credit card charges without upgrade

### Terraform Benefits
- 📝 Version control your infrastructure
- 🔄 Reproducible deployments
- 🔧 Modular and reusable
- 🚀 Faster than manual setup

## 🛠️ Common Commands

```bash
# Terraform
terraform init      # Initialize working directory
terraform plan      # Preview changes
terraform apply     # Apply changes
terraform destroy   # Destroy resources

# GCP
gcloud projects list                 # List projects
gcloud compute instances list        # List VMs
gcloud storage ls                    # List buckets
gcloud services list --enabled       # List enabled APIs
```

## 🔒 Security Reminders

1. ✅ Set up billing alerts
2. ✅ Never commit `terraform.tfvars` or credentials
3. ✅ Use minimal IAM permissions
4. ✅ Enable MFA on your account
5. ✅ Review resources regularly

## 🐛 Troubleshooting

### "API not enabled"
```bash
gcloud services enable SERVICE_NAME.googleapis.com
```

### "Quota exceeded"
Check the [GCP Free Tier Guide](docs/gcp-free-tier-guide.md) for limits.

### "Authentication error"
```bash
gcloud auth application-default login
```

## 📞 Getting Help

1. Check documentation in `docs/`
2. Review example code in `examples/`
3. Search [Stack Overflow](https://stackoverflow.com/questions/tagged/google-cloud-platform)
4. Ask in [r/googlecloud](https://reddit.com/r/googlecloud)

## 🎓 Learning Path

**Week 1-2:** Foundation
- Set up environment
- Deploy first resources
- Learn Terraform basics

**Week 3-4:** Core Services
- Compute Engine
- Cloud Functions
- Cloud Storage
- Firestore

**Week 5-6:** Advanced Topics
- Cloud Run
- CI/CD with Cloud Build
- Pub/Sub messaging

**Week 7-8:** Data & Production
- BigQuery
- Monitoring & logging
- Security best practices

**Week 9-12:** Real Projects
- Build complete applications
- Multi-service architectures
- Production deployments

See [roadmap.md](docs/roadmap.md) for details!

## 🎉 Success Stories

After completing this POC, you'll be able to:
- ✅ Deploy infrastructure via code
- ✅ Build serverless applications
- ✅ Manage cloud resources
- ✅ Stay within free tier
- ✅ Create production-ready projects

## 🔄 Next Steps

1. ✅ Complete setup script
2. ✅ Deploy example project
3. ✅ Read documentation
4. ✅ Follow learning roadmap
5. ✅ Build your own project
6. ✅ Share your success!

---

**Ready to build in the cloud? Let's go! 🚀**

For detailed documentation, see [README.md](README.md)

