resource "google_service_account" "ga4_e2e_processing" {
  account_id   = "ga4-e2e-processing"
  display_name = "ga4-e2e-processing"
  project      = google_project.project.project_id
  description  = "Service account for the End to End journeys dataform pipeline. The pipeline will process GA4 data received from GOV Services"
}

resource "google_service_account_iam_member" "ga4_e2e_processing_dataform_agent_impersonation" {
  for_each           = toset(local.dataform_sa_impersonation_roles)
  service_account_id = google_service_account.ga4_e2e_processing.name
  role               = each.key
  member             = "serviceAccount:service-${google_project.project.number}@gcp-sa-dataform.iam.gserviceaccount.com"
}

resource "google_service_account_iam_member" "ga4_e2e_processing_developer_act_as" {
  service_account_id = google_service_account.ga4_e2e_processing.name
  role               = "roles/iam.serviceAccountUser"
  member             = "group:gcp-gds-bq-processing-editors@digital.cabinet-office.gov.uk"
}

resource "google_project_iam_member" "ga4_e2e_processing_job_user" {
  project = google_project.project.project_id
  role    = "roles/bigquery.jobUser"
  member  = "serviceAccount:${google_service_account.ga4_e2e_processing.email}"
}

resource "google_bigquery_dataset" "e2e_ga4_processing" {
  dataset_id = "e2e_ga4_processing"
  project    = google_project.project.project_id
  location   = "europe-west2"
}

resource "google_bigquery_dataset" "e2e_dataform_assertions" {
  dataset_id = "e2e_dataform_assertions"
  project    = google_project.project.project_id
  location   = "europe-west2"
}

resource "google_bigquery_dataset_iam_member" "ga4_e2e_processing_editor" {
  for_each = toset([
    google_bigquery_dataset.e2e_ga4_processing.dataset_id,
    google_bigquery_dataset.e2e_dataform_assertions.dataset_id,
  ])
  dataset_id = each.key
  role       = "roles/bigquery.dataEditor"
  member     = "serviceAccount:${google_service_account.ga4_e2e_processing.email}"
}

# E2E Dataform repository
resource "google_dataform_repository" "ga4_e2e_processing" {
  provider = google-beta
  project  = google_project.project.project_id
  region   = "europe-west2"
  name     = "ga4-e2e-processing"

  git_remote_settings {
    url                                 = "https://github.com/alphagov/end-to-end-user-journey.git"
    default_branch                      = "main"
    authentication_token_secret_version = "projects/${google_project.project.number}/secrets/e2e-dataform-github/versions/latest" # pragma: allowlist secret
  }

  service_account = google_service_account.ga4_e2e_processing.email
}

import {
  to = google_dataform_repository.ga4_e2e_processing
  id = "projects/gds-bq-processing/locations/europe-west2/repositories/ga4-e2e-processing"
}

# Compiles main daily at 13:30 UTC; settings come from workflow_settings.yaml (prod)
resource "google_dataform_repository_release_config" "ga4_e2e_processing_production" {
  provider   = google-beta
  project    = google_project.project.project_id
  region     = "europe-west2"
  repository = google_dataform_repository.ga4_e2e_processing.name
  name       = "production"

  git_commitish = "main"
  cron_schedule = "30 13 * * *"
  time_zone     = "Etc/UTC"
}
