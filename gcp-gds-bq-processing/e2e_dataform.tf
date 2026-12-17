# End to End journeys (apprenticeship) Dataform pipeline
resource "google_service_account" "ga4_e2e_processing" {
  account_id   = "ga4-e2e-processing"
  display_name = "ga4-e2e-processing"
  project      = google_project.project.project_id
  description  = "Runs the ga4-e2e-processing Dataform pipeline (alphagov/end-to-end-user-journey)"
}

import {
  to = google_service_account.ga4_e2e_processing
  id = "projects/gds-bq-processing/serviceAccounts/ga4-e2e-processing@gds-bq-processing.iam.gserviceaccount.com"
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

import {
  to = google_bigquery_dataset.e2e_ga4_processing
  id = "projects/gds-bq-processing/datasets/e2e_ga4_processing"
}

resource "google_bigquery_dataset" "e2e_dataform_assertions" {
  dataset_id = "e2e_dataform_assertions"
  project    = google_project.project.project_id
  location   = "europe-west2"
}

import {
  to = google_bigquery_dataset.e2e_dataform_assertions
  id = "projects/gds-bq-processing/datasets/e2e_dataform_assertions"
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
