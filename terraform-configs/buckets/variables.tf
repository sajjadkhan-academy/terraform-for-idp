variable "project_id" {
  description = "GCP project ID"
  type        = string
}

variable "region" {
  description = "Region for the bucket"
  type        = string
  default     = "US"
}

variable "bucket_name" {
  description = "Bucket name"
  type        = string
}

variable "labels" {
  description = "Labels for the bucket"
  type        = map(string)
  default     = {}
}