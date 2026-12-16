resource "google_bigquery_dataset_iam_member" "govuk_feedback_processing_dw_s_dataset_editor" {
  project    = "govuk-user-feedback"
  dataset_id = google_bigquery_dataset.govuk_feedback_processing_dw_s.dataset_id
  role       = "roles/bigquery.dataEditor"
  member     = "serviceAccount:feedback-processing-prod@gds-bq-processing.iam.gserviceaccount.com"
}
