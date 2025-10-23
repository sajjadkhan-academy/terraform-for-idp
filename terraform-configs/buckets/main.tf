terraform {
  required_version = ">= 1.6.0"

  required_providers {
    google = {
      source  = "hashicorp/google"
      version = "~> 6.0"
    }
  }
}

provider "google" {
  project = var.project_id
  region  = var.region
}

module "bucket" {
  source = "../../modules/gcp-bucket"

  project_id   = var.project_id
  bucket_name  = var.bucket_name
  location     = var.region
  labels       = var.labels
}