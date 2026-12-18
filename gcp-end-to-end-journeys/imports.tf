import {
  id = "end-to-end-journeys"
  to = module.managed_project.google_project.project
}

import {
  id = "projects/end-to-end-journeys/datasets/flattened_dataset"
  to = google_bigquery_dataset.flattened_dataset
}

import {
  id = "projects/end-to-end-journeys/datasets/e2e_output"
  to = google_bigquery_dataset.e2e_output
}
