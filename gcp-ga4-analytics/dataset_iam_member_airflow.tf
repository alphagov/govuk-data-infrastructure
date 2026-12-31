# Airflow service accounts permission to read the raw GA4 export
resource "google_bigquery_dataset_iam_member" "airflow_events_reader" {
  for_each = toset([
    "serviceAccount:airflow-orchestration@gds-bq-processing.iam.gserviceaccount.com",
    "serviceAccount:ga4-airflow-test@gds-bq-processing.iam.gserviceaccount.com",
  ])

  dataset_id = "analytics_330577055"
  role       = "roles/bigquery.dataViewer"
  member     = each.key
}
