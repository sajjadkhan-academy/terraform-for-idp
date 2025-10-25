# GCP GKE Cluster Terraform Module

This Terraform module creates a Google Kubernetes Engine (GKE) cluster.

## Usage

```hcl
module "gke_cluster" {
  source             = "./modules/gcp-k8s"
  project_id         = "your-gcp-project-id"
  name               = "my-gke-cluster"
  location           = "us-central1"
  node_locations     = ["us-central1-a", "us-central1-b"]
  initial_node_count = 1
  machine_type       = "e2-medium"
}
```

## Inputs

| Name | Description | Type | Default | Required |
|------|-------------|------|---------|:--------:|
| project_id | The project ID to host the cluster in | `string` | n/a | yes |
| name | The name of the cluster | `string` | `"gke-cluster"` | no |
| location | The location (region or zone) to host the cluster in | `string` | n/a | yes |
| node_locations | The zones to create the GKE cluster in | `list(string)` | `[]` | no |
| initial_node_count | The number of nodes to create in this cluster's default node pool. | `number` | `1` | no |
| machine_type | The machine type to use for GKE nodes. | `string` | `"e2-medium"` | no |

## Outputs

| Name | Description |
|------|-------------|
| cluster_name | The name of the GKE cluster |
| cluster_endpoint | The endpoint of the GKE cluster |
| cluster_ca_certificate | The public certificate that is the root of trust for the cluster |
