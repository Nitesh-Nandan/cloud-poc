# GCP Free Tier Comprehensive Guide

## 🎁 Overview

Google Cloud Platform offers two types of free usage:
1. **Always Free**: No expiration, available to all GCP customers
2. **Free Trial**: $300 credit valid for 90 days

## 🔄 Always Free Tier (Monthly Limits)

### Compute Services

#### Compute Engine
- **1 f1-micro VM instance/month** (US regions only: us-west1, us-central1, us-east1)
  - 0.6 GB memory
  - Shared CPU
  - 30 GB HDD persistent disk
  - 5 GB snapshot storage
- **Use Cases**: 
  - Personal website/blog
  - Development server
  - Small API backend
  - Automation scripts

#### Cloud Run
- **2 million requests/month**
- **360,000 GB-seconds memory**
- **180,000 vCPU-seconds**
- **1 GB network egress** (North America)
- **Use Cases**:
  - Serverless APIs
  - Web applications
  - Microservices
  - Event-driven processing

#### Cloud Functions
- **2 million invocations/month**
- **400,000 GB-seconds compute time**
- **200,000 GHz-seconds compute time**
- **5 GB network egress**
- **Use Cases**:
  - Webhooks
  - File processing triggers
  - Scheduled tasks
  - API endpoints

#### App Engine
- **28 frontend instance hours/day**
- **9 backend instance hours/day**
- **1 GB egress/day**
- **Use Cases**:
  - Web applications
  - Mobile backends

### Storage Services

#### Cloud Storage
- **5 GB standard storage/month** (Regional, US regions)
- **5,000 Class A operations/month** (writes)
- **50,000 Class B operations/month** (reads)
- **1 GB network egress/month** (except to China & Australia)
- **Use Cases**:
  - Static website hosting
  - Backup storage
  - File sharing
  - Media storage

#### Cloud Firestore
- **1 GB storage**
- **50,000 reads/day**
- **20,000 writes/day**
- **20,000 deletes/day**
- **Use Cases**:
  - NoSQL database
  - Real-time sync
  - Mobile/web app data
  - User profiles

#### Cloud Firestore in Datastore Mode
- **1 GB storage**
- **50,000 reads/day**
- **20,000 writes/day**
- **20,000 deletes/day**

### Networking

#### Cloud VPC
- **All customers**: VPC, subnets, firewall rules
- **1 GB egress/month** from VM to most worldwide destinations

#### Cloud Load Balancing
- Limited free tier for HTTP(S) and network load balancing
- **Forwarding rules**: First 5 are free

### Data Analytics

#### BigQuery
- **1 TB querying/month**
- **10 GB storage/month**
- **Use Cases**:
  - Data analysis
  - Log analysis
  - Business intelligence
  - SQL queries on large datasets

#### Pub/Sub
- **10 GB messages/month**
- **Use Cases**:
  - Event streaming
  - Async messaging
  - Microservices communication
  - IoT data ingestion

### Operations

#### Cloud Logging
- **First 50 GB/month free**
- **Use Cases**:
  - Application logging
  - System monitoring
  - Debugging
  - Audit trails

#### Cloud Monitoring
- **150 MB/month** of metrics
- **Use Cases**:
  - Resource monitoring
  - Performance tracking
  - Alerting

#### Cloud Build
- **120 build-minutes/day**
- **Use Cases**:
  - CI/CD pipelines
  - Container builds
  - Automated deployments

#### Cloud Scheduler
- **3 jobs/month**
- **Use Cases**:
  - Cron jobs
  - Scheduled tasks
  - Automated workflows

### Machine Learning & AI

#### Cloud Vision API
- **1,000 units/month** (label detection, OCR, etc.)

#### Cloud Speech-to-Text
- **60 minutes/month** of audio processing

#### Cloud Natural Language API
- **5,000 units/month**

### Other Services

#### Cloud Shell
- **5 GB persistent disk storage**
- **50 hours/week** usage
- Web-based terminal with pre-installed tools

#### Artifact Registry
- **0.5 GB storage/month**

## 💰 Free Trial ($300 Credit)

### Duration
- **90 days** from activation

### Coverage
- Can be used for **any GCP service**
- Not available for:
  - Quota increases
  - Premium support
  - Some marketplace products

### Best Uses During Trial
1. **Test premium services**: Cloud SQL, GKE, Cloud Spanner
2. **Large-scale experiments**: High-compute workloads
3. **Data processing**: Dataflow, Dataproc
4. **Machine Learning**: Vertex AI, custom models
5. **Networking**: Cloud CDN, Premium Tier networking

## 🚨 Important Limitations & Tips

### Geographic Restrictions
- **f1-micro VM**: Must be in US regions (us-west1, us-central1, us-east1)
- **Cloud Storage**: Standard storage in US regions for free tier

### Billing Required
- You **must enable billing** even for free tier
- Set up billing alerts to avoid surprises
- No automatic charges until you upgrade to paid

### Quota Limits
- Free tier has standard quotas
- May need to request increases for some services

### Network Egress
- Most expensive part of cloud costs
- Free tier includes limited egress
- Egress to China and Australia not included in free tier

### Best Practices for Staying Free

1. **Set Budget Alerts**
   ```bash
   # Set up alerts at $0, $1, $5
   gcloud billing budgets create --billing-account=BILLING_ID \
     --display-name="Free Tier Alert" \
     --budget-amount=1
   ```

2. **Use Regional Resources in US**
   - Deploy in us-central1, us-west1, or us-east1
   - Avoid premium networking tier

3. **Monitor Usage**
   ```bash
   # Check current usage
   gcloud compute instances list
   gcloud storage ls
   ```

4. **Automate Start/Stop**
   - Use Cloud Scheduler to stop VMs when not needed
   - Implement auto-shutdown scripts

5. **Optimize Storage**
   - Use lifecycle policies to delete old objects
   - Compress files before uploading
   - Use nearline/coldline for archives (though not free tier)

## 📊 Sample Free Tier Architecture

### Personal Website + API
```
┌─────────────────────────────────────────┐
│ Cloud Storage (Static Website)          │
│ - 5 GB free storage                     │
│ - 50K reads/month                       │
└─────────────────────────────────────────┘
                │
                ▼
┌─────────────────────────────────────────┐
│ Cloud Functions (API Backend)           │
│ - 2M invocations/month                  │
│ - Serverless, auto-scaling              │
└─────────────────────────────────────────┘
                │
                ▼
┌─────────────────────────────────────────┐
│ Cloud Firestore (Database)              │
│ - 1 GB storage                          │
│ - 50K reads/day                         │
└─────────────────────────────────────────┘
```

### Data Processing Pipeline
```
┌─────────────────────────────────────────┐
│ Cloud Scheduler (Trigger)               │
│ - 3 jobs/month                          │
└─────────────────────────────────────────┘
                │
                ▼
┌─────────────────────────────────────────┐
│ Cloud Functions (Data Collection)       │
│ - Process & transform data              │
└─────────────────────────────────────────┘
                │
                ▼
┌─────────────────────────────────────────┐
│ BigQuery (Analytics)                    │
│ - 1 TB queries/month                    │
│ - 10 GB storage                         │
└─────────────────────────────────────────┘
```

## 🔗 Useful Links

- [Official Free Tier Page](https://cloud.google.com/free)
- [Pricing Calculator](https://cloud.google.com/products/calculator)
- [Always Free Usage Limits](https://cloud.google.com/free/docs/free-cloud-features)
- [Billing Documentation](https://cloud.google.com/billing/docs)

## ⚡ Pro Tips

1. **Combine Services**: Use multiple free services together for powerful architectures
2. **Stay Updated**: Google occasionally updates free tier offerings
3. **Monitor Daily**: Check usage in Cloud Console regularly
4. **Use Labels**: Tag resources for better cost tracking
5. **Automate Everything**: Use Terraform to manage and replicate your setup
6. **Test First**: Use free tier to prototype before scaling
7. **Cloud Shell**: Use it for quick tasks instead of running local tools

---

**Remember**: The free tier is perfect for learning, personal projects, and small-scale automation. Plan your architecture to maximize these limits!

