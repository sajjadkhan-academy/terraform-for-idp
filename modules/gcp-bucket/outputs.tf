output "bucket_name" {
  description = "The name of the bucket"
  value       = google_storage_bucket.this.name
}

output "bucket_self_link" {
  description = "Self link of the created bucket"
  value       = google_storage_bucket.this.self_link
}

output "url" {
  description = "Public URL (if applicable)"
  value       = "gs://${google_storage_bucket.this.name}"
}