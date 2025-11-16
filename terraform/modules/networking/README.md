# Networking Module

This module creates and configures VPC networking resources.

## Features

- VPC network creation
- Subnet configuration
- Firewall rules
- Cloud NAT
- VPC peering (optional)

## Usage

### Basic VPC with Subnets
```hcl
module "vpc" {
  source = "./modules/networking"
  
  project_id   = var.project_id
  network_name = "my-vpc"
  
  subnets = [
    {
      subnet_name   = "subnet-us-central"
      subnet_region = "us-central1"
      subnet_ip     = "10.0.0.0/24"
    }
  ]
  
  firewall_rules = [
    {
      name      = "allow-ssh"
      direction = "INGRESS"
      priority  = 1000
      allow = [{
        protocol = "tcp"
        ports    = ["22"]
      }]
      source_ranges = ["0.0.0.0/0"]
    }
  ]
}
```

## Inputs

| Name | Description | Type | Default | Required |
|------|-------------|------|---------|----------|
| project_id | GCP project ID | string | - | yes |
| network_name | VPC network name | string | - | yes |
| subnets | Subnet configurations | list(object) | [] | no |
| firewall_rules | Firewall rule configurations | list(object) | [] | no |

## Outputs

| Name | Description |
|------|-------------|
| network_name | Name of the VPC network |
| network_self_link | Self link of the VPC |
| subnet_names | Names of created subnets |

