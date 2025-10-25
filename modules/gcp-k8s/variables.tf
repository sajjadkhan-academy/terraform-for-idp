variable "project_id" {
  description = "The project ID to host the cluster in"
  type        = string
}

variable "name" {
  description = "The name of the cluster"
  type        = string
  default     = "gke-cluster"
}

variable "location" {
  description = "The location (region or zone) to host the cluster in"
  type        = string
}

variable "node_locations" {
  description = "The zones to create the GKE cluster in"
  type        = list(string)
  default     = []
}

variable "initial_node_count" {
  description = "The number of nodes to create in this cluster's default node pool."
  type        = number
  default     = 1
}

variable "machine_type" {
  description = "The machine type to use for GKE nodes."
  type        = string
  default     = "e2-medium"
}
