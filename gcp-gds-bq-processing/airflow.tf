# Service account the Airflow environment runs as
resource "google_service_account" "airflow_orchestration" {
  project      = google_project.project.project_id
  account_id   = "airflow-orchestration"
  display_name = "Airflow Orchestration"
  description  = "Service account for the managed Airflow environment that orchestrates data pipelines"
}

# To start BQ jobs
resource "google_project_iam_member" "airflow_orchestration" {
  for_each = toset([
    "roles/composer.worker",
    "roles/bigquery.jobUser",
    "roles/logging.logWriter",
  ])

  project = google_project.project.project_id
  role    = each.key
  member  = google_service_account.airflow_orchestration.member
}

# to run daatform
resource "google_dataform_repository_iam_member" "airflow_ga4_dataform_editor" {
  provider   = google-beta
  project    = google_project.project.project_id
  region     = google_dataform_repository.govuk_ga4_processing.region
  repository = google_dataform_repository.govuk_ga4_processing.name
  role       = "roles/dataform.editor"
  member     = google_service_account.airflow_orchestration.member
}

# new temp dataset for when we run both side by side in bq-processing
resource "google_bigquery_dataset" "ga4_airflow_test" {
  project     = google_project.project.project_id
  dataset_id  = "govuk_ga4_airflow_test"
  location    = "europe-west2"
  description = "Temporary GA4 pipeline output used to test Airflow before switching from the Dataform schedule"
}

# Service account that runs the GA4 pipeline during testing, with write access to the test dataset only
resource "google_service_account" "ga4_airflow_test" {
  project      = google_project.project.project_id
  account_id   = "ga4-airflow-test"
  display_name = "GA4 Airflow Test"
  description  = "Runs the GA4 Dataform pipeline from Airflow during testing"
}

resource "google_project_iam_member" "ga4_airflow_test_job_user" {
  project = google_project.project.project_id
  role    = "roles/bigquery.jobUser"
  member  = google_service_account.ga4_airflow_test.member
}

resource "google_bigquery_dataset_iam_member" "ga4_airflow_test_editor" {
  project    = google_project.project.project_id
  dataset_id = google_bigquery_dataset.ga4_airflow_test.dataset_id
  role       = "roles/bigquery.dataEditor"
  member     = google_service_account.ga4_airflow_test.member
}

# Check the test output
resource "google_bigquery_dataset_iam_member" "airflow_ga4_test_editor" {
  project    = google_project.project.project_id
  dataset_id = google_bigquery_dataset.ga4_airflow_test.dataset_id
  role       = "roles/bigquery.dataEditor"
  member     = google_service_account.airflow_orchestration.member
}

# Start Dataform  as the test account
resource "google_service_account_iam_member" "airflow_act_as_ga4_test" {
  service_account_id = google_service_account.ga4_airflow_test.name
  role               = "roles/iam.serviceAccountUser"
  member             = google_service_account.airflow_orchestration.member
}

# Run Dataform as the test account
resource "google_service_account_iam_member" "ga4_airflow_test_dataform_agent_impersonation" {
  for_each           = toset(local.dataform_sa_impersonation_roles)
  service_account_id = google_service_account.ga4_airflow_test.name
  role               = each.key
  member             = "serviceAccount:service-${google_project.project.number}@gcp-sa-dataform.iam.gserviceaccount.com"
}
