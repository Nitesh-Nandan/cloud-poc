# Google Cloud Platform POC with Terraform

## 🎯 Overview

This repository demonstrates how to use **Terraform** to manage Google Cloud Platform (GCP) infrastructure for personal projects and automation, leveraging GCP's **Always Free tier** to minimize costs.

## 📋 Project Objectives

1. **Learn GCP Services**: Explore core GCP services suitable for personal projects
2. **Infrastructure as Code**: Use Terraform to declaratively manage cloud resources
3. **Cost Optimization**: Maximize the use of GCP's free tier offerings
4. **Automation**: Build automated workflows and CI/CD pipelines
5. **Personal Projects**: Deploy real-world applications and services

## 🎁 GCP Free Tier Benefits

### Always Free Products (No Expiration)
- **Compute Engine**: 1 f1-micro VM instance per month (US regions)
- **Cloud Storage**: 5 GB standard storage per month
- **Cloud Functions**: 2 million invocations per month
- **Cloud Run**: 2 million requests per month
- **Cloud Build**: 120 build-minutes per day
- **Cloud Pub/Sub**: 10 GB of messages per month
- **Cloud Logging**: 50 GB of logs per month
- **BigQuery**: 1 TB of querying per month
- **Cloud Firestore**: 1 GB storage + 50K reads/20K writes per day
- **Cloud Scheduler**: 3 jobs per month

### 90-Day Trial ($300 Credit)
- Explore any GCP service
- Great for POC and learning

## 🏗️ Repository Structure

```
cloud-poc/
├── README.md                      # This file
├── docs/
│   ├── gcp-free-tier-guide.md    # Detailed free tier breakdown
│   ├── terraform-basics.md       # Terraform fundamentals
│   ├── project-ideas.md          # Personal project suggestions
│   └── roadmap.md                # Implementation roadmap
├── terraform/
│   ├── README.md                 # Terraform setup guide
│   ├── main.tf                   # Main configuration
│   ├── variables.tf              # Variable definitions
│   ├── outputs.tf                # Output definitions
│   ├── terraform.tfvars.example  # Example variables
│   └── modules/                  # Reusable modules
│       ├── compute-instance/     # VM instance module
│       ├── cloud-storage/        # Storage bucket module
│       ├── cloud-function/       # Cloud Function module
│       ├── cloud-run/            # Cloud Run module
│       └── networking/           # VPC and networking
├── examples/
│   ├── static-website/           # Host static site on GCS
│   ├── serverless-api/           # API with Cloud Functions
│   ├── container-app/            # Containerized app on Cloud Run
│   └── data-pipeline/            # Data processing pipeline
└── scripts/
    ├── setup.sh                  # Initial setup script
    └── cleanup.sh                # Resource cleanup script
```

## 🚀 Quick Start

### Prerequisites

1. **Google Cloud Account**: Sign up at [cloud.google.com](https://cloud.google.com)
2. **Terraform**: Install from [terraform.io](https://www.terraform.io/downloads)
3. **gcloud CLI**: Install from [cloud.google.com/sdk](https://cloud.google.com/sdk/docs/install)

### Initial Setup

```bash
# 1. Clone this repository
git clone <your-repo-url>
cd cloud-poc

# 2. Authenticate with Google Cloud
gcloud auth login
gcloud auth application-default login

# 3. Create a new GCP project
gcloud projects create YOUR-PROJECT-ID --name="Personal Cloud POC"
gcloud config set project YOUR-PROJECT-ID

# 4. Enable billing (required even for free tier)
# Do this via console: https://console.cloud.google.com/billing

# 5. Enable required APIs
gcloud services enable compute.googleapis.com
gcloud services enable storage.googleapis.com
gcloud services enable cloudfunctions.googleapis.com
gcloud services enable run.googleapis.com
gcloud services enable cloudbuild.googleapis.com

# 6. Initialize Terraform
cd terraform
terraform init
```

## 📚 Learning Path

### Phase 1: Foundation (Week 1-2)
- [ ] Set up GCP account and project
- [ ] Install and configure tools
- [ ] Learn Terraform basics
- [ ] Deploy first VM instance

### Phase 2: Core Services (Week 3-4)
- [ ] Explore Cloud Storage
- [ ] Deploy Cloud Functions
- [ ] Set up Cloud Run
- [ ] Configure networking

### Phase 3: Automation (Week 5-6)
- [ ] Set up Cloud Build for CI/CD
- [ ] Create Cloud Scheduler jobs
- [ ] Implement monitoring and logging
- [ ] Build data pipelines

### Phase 4: Real Projects (Week 7+)
- [ ] Deploy personal website
- [ ] Build serverless API
- [ ] Create automation workflows
- [ ] Implement data analytics

## 💡 Personal Project Ideas

1. **Personal Website/Blog**: Static site on Cloud Storage + Cloud CDN
2. **API Gateway**: Serverless APIs with Cloud Functions/Cloud Run
3. **File Processing**: Automated file processing with Cloud Functions
4. **Data Analytics**: BigQuery for personal data analysis
5. **Home Automation**: IoT data collection and processing
6. **Backup Solution**: Automated backup to Cloud Storage
7. **Web Scraper**: Scheduled scraping with Cloud Functions
8. **Notification System**: Pub/Sub + Cloud Functions for alerts

## 🔒 Security Best Practices

- Use service accounts with minimal permissions
- Never commit credentials to Git
- Enable VPC Service Controls
- Use Secret Manager for sensitive data
- Regularly audit IAM permissions
- Enable Cloud Audit Logs

## 💰 Cost Management

- Set up budget alerts
- Use the pricing calculator
- Monitor resource usage
- Shut down unused resources
- Leverage Cloud Scheduler to stop/start resources
- Use preemptible VMs when possible

## 📖 Documentation

- [GCP Free Tier Guide](./docs/gcp-free-tier-guide.md)
- [Terraform Basics](./docs/terraform-basics.md)
- [Project Ideas](./docs/project-ideas.md)
- [Implementation Roadmap](./docs/roadmap.md)

## 🛠️ Tools & Resources

### Essential Tools
- [Terraform](https://www.terraform.io/)
- [gcloud CLI](https://cloud.google.com/sdk/gcloud)
- [Cloud Console](https://console.cloud.google.com)

### Learning Resources
- [GCP Documentation](https://cloud.google.com/docs)
- [Terraform GCP Provider](https://registry.terraform.io/providers/hashicorp/google/latest/docs)
- [GCP Free Tier](https://cloud.google.com/free)
- [Google Codelabs](https://codelabs.developers.google.com/)

## 🤝 Contributing

This is a personal POC project, but feel free to fork and adapt for your own use!

## 📝 License

MIT License - Feel free to use this for your own learning and projects.

---

**Next Steps**: Start with the [Implementation Roadmap](./docs/roadmap.md) to plan your journey!

