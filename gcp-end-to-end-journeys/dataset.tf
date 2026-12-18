resource "google_bigquery_dataset" "flattened_dataset" {
  dataset_id = "flattened_dataset"
  project    = "end-to-end-journeys"
  location   = "europe-west2"
}

resource "google_bigquery_dataset" "e2e_output" {
  dataset_id = "e2e_output"
  project    = "end-to-end-journeys"
  location   = "europe-west2"
}
