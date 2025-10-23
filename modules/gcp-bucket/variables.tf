variable "project_id" {
  description = "GCP project ID where the bucket will be created"
  type        = string
}

variable "bucket_name" {
  description = "Name of the GCS bucket"
  type        = string
}

variable "location" {
  description = "Location for the bucket (e.g. US, EU, asia-south1)"
  type        = string
  default     = "US"
}

variable "storage_class" {
  description = "Storage class for the bucket (e.g. STANDARD, NEARLINE, COLDLINE, ARCHIVE)"
  type        = string
  default     = "STANDARD"
}

variable "force_destroy" {
  description = "Whether to force destroy the bucket even if not empty"
  type        = bool
  default     = false
}

variable "uniform_bucket_level_access" {
  description = "Whether to enable uniform bucket-level access"
  type        = bool
  default     = true
}

variable "versioning_enabled" {
  description = "Enable object versioning"
  type        = bool
  default     = false
}

variable "lifecycle_age_days" {
  description = "Delete objects older than this number of days (set 0 to disable rule)"
  type        = number
  default     = 0
}

variable "labels" {
  description = "Map of labels to apply to the bucket"
  type        = map(string)
  default     = {}
}