# GCS Bucket Module

This module creates a Google Cloud Storage bucket.

## Usage

```hcl
module "bucket" {
  source  = "git::https://github.com/your-org/terraform-modules.git//modules/gcs-bucket?ref=v1.0.0"

  project_id   = "my-gcp-project"
  bucket_name  = "my-idp-managed-bucket"
  location     = "US"
  storage_class = "STANDARD"
  labels = {
    environment = "dev"
    owner       = "idp"
  }
}