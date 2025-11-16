resource "google_cloudfunctions_function" "function" {
  name    = var.function_name
  region  = var.region
  runtime = var.runtime

  available_memory_mb   = var.available_memory_mb
  timeout               = var.timeout
  entry_point           = var.entry_point
  max_instances         = var.max_instances
  min_instances         = var.min_instances
  ingress_settings      = var.ingress_settings
  service_account_email = var.service_account_email

  source_archive_bucket = var.source_archive_bucket
  source_archive_object = var.source_archive_object

  trigger_http = var.trigger_http

  dynamic "event_trigger" {
    for_each = var.event_trigger != null ? [var.event_trigger] : []
    content {
      event_type = event_trigger.value.event_type
      resource   = event_trigger.value.resource

      dynamic "failure_policy" {
        for_each = event_trigger.value.failure_policy != null ? [event_trigger.value.failure_policy] : []
        content {
          retry = failure_policy.value.retry
        }
      }
    }
  }

  environment_variables = var.environment_variables

  labels = var.labels
}

# Make HTTP function publicly accessible
resource "google_cloudfunctions_function_iam_member" "invoker" {
  count = var.trigger_http ? 1 : 0

  project        = var.project_id
  region         = var.region
  cloud_function = google_cloudfunctions_function.function.name

  role   = "roles/cloudfunctions.invoker"
  member = "allUsers"
}

