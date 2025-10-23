terraform {
  required_providers {
    google = {
      source  = "hashicorp/google"
    }
  }
}

resource "google_storage_bucket" "this" {
  name                        = var.bucket_name
  location                    = var.location
  project                     = var.project_id
  force_destroy               = var.force_destroy
  uniform_bucket_level_access  = var.uniform_bucket_level_access

  storage_class = var.storage_class

  versioning {
    enabled = var.versioning_enabled
  }

  labels = merge(
    {
      "managed_by" = "idp"
    },
    var.labels
  )

  lifecycle_rule {
    condition {
      age = var.lifecycle_age_days
    }
    action {
      type = "Delete"
    }
  }
}