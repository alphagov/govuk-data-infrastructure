locals {
  ga4_e2e_processing_sa = "serviceAccount:ga4-e2e-processing@gds-bq-processing.iam.gserviceaccount.com"
}

# Read the GA4 export (dataset owned by the GA4 BigQuery link, so access only)
resource "google_bigquery_dataset_iam_member" "ga4_export_reader" {
  dataset_id = "analytics_545870151"
  role       = "roles/bigquery.dataViewer"
  member     = local.ga4_e2e_processing_sa
}

# Write pipeline outputs
resource "google_bigquery_dataset_iam_member" "pipeline_output_editor" {
  for_each = toset([
    google_bigquery_dataset.flattened_dataset.dataset_id,
    google_bigquery_dataset.e2e_output.dataset_id,
  ])
  dataset_id = each.key
  role       = "roles/bigquery.dataEditor"
  member     = local.ga4_e2e_processing_sa
}
