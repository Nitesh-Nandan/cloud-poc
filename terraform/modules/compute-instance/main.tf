resource "google_compute_instance" "instance" {
  name         = var.instance_name
  machine_type = var.machine_type
  zone         = var.zone

  tags = var.tags

  boot_disk {
    initialize_params {
      image = var.image
      size  = var.disk_size
      type  = var.disk_type
    }
  }

  network_interface {
    network = var.network

    dynamic "access_config" {
      for_each = var.enable_public_ip ? [1] : []
      content {
        # Ephemeral public IP
      }
    }
  }

  metadata = merge(
    var.metadata,
    {
      managed_by = "terraform"
    }
  )

  metadata_startup_script = var.startup_script != "" ? var.startup_script : null

  service_account {
    scopes = var.service_account_scopes
  }

  labels = var.labels

  lifecycle {
    create_before_destroy = true
  }
}

