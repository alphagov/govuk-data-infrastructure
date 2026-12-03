resource "google_project_iam_member" "compute_service_agent" {
  project = module.managed_project.project.project_id
  role    = "roles/compute.serviceAgent"
  member  = "serviceAccount:service-384988117066@compute-system.iam.gserviceaccount.com"
}

resource "google_project_iam_member" "pubsub_service_agent" {
  project = module.managed_project.project.project_id
  role    = "roles/pubsub.serviceAgent"
  member  = "serviceAccount:service-384988117066@gcp-sa-pubsub.iam.gserviceaccount.com"
}

removed {
  from = google_project_iam_policy.project

  lifecycle {
    destroy = false
  }
}

removed {
  from = google_storage_bucket.backend

  lifecycle {
    destroy = false
  }
}