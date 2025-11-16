# Compute Instance Module

This module creates and configures Google Compute Engine VM instances.

## Features

- Free tier f1-micro instance support
- Customizable machine types
- Boot disk configuration
- Network configuration with public IP
- Startup scripts
- Labels and metadata
- Firewall rules

## Usage

```hcl
module "web_server" {
  source = "./modules/compute-instance"
  
  project_id    = var.project_id
  instance_name = "web-server"
  machine_type  = "f1-micro"
  zone          = "us-central1-a"
  
  tags = ["http-server", "https-server"]
  
  startup_script = <<-EOF
    #!/bin/bash
    apt-get update
    apt-get install -y nginx
    systemctl start nginx
  EOF
}
```

## Inputs

| Name | Description | Type | Default | Required |
|------|-------------|------|---------|----------|
| project_id | GCP project ID | string | - | yes |
| instance_name | Name of the instance | string | - | yes |
| machine_type | Machine type | string | "f1-micro" | no |
| zone | GCP zone | string | "us-central1-a" | no |
| image | Boot disk image | string | "debian-cloud/debian-11" | no |
| disk_size | Boot disk size (GB) | number | 30 | no |
| tags | Network tags | list(string) | [] | no |
| startup_script | Startup script | string | "" | no |

## Outputs

| Name | Description |
|------|-------------|
| instance_name | Name of the instance |
| external_ip | External IP address |
| internal_ip | Internal IP address |
| self_link | Self link of the instance |

