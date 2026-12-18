# E2E pipeline reads GOVUK flattened events for the apprenticeship join
resource "google_bigquery_dataset_iam_member" "e2e_flattened_dataset_reader" {
  dataset_id = "flattened_dataset"
  role       = google_project_iam_custom_role.gds_bigquery_read_access.name
  member     = "serviceAccount:ga4-e2e-processing@gds-bq-processing.iam.gserviceaccount.com"
}
