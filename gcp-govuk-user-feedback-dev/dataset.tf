resource "google_bigquery_dataset" "govuk_feedback_processing_dw_s" {
  project    = "govuk-user-feedback-dev"
  dataset_id = "govuk_feedback_processing_dw_s"
  location   = "europe-west2"
}
