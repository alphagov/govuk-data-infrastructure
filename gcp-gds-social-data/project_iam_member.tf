# Roles the Composer environment and its ingestion pods run with
locals {
  composer_social_ingestion_roles = [
    "roles/artifactregistry.reader",
    "roles/bigquery.dataEditor",
    "roles/bigquery.jobUser",
    "roles/composer.admin",
    "roles/composer.worker",
    "roles/iap.httpsResourceAccessor",
    "roles/logging.logWriter",
    "roles/monitoring.metricWriter",
    "roles/monitoring.viewer",
    "roles/secretmanager.secretAccessor",
    "roles/storage.objectAdmin",
    "roles/workflows.invoker",
  ]
}

resource "google_project_iam_member" "composer_social_ingestion" {
  for_each = toset(local.composer_social_ingestion_roles)

  project = "gds-social-data"
  role    = each.value
  member  = google_service_account.composer_social_ingestion.member
}
