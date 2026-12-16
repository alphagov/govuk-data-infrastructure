import {
  id = "govuk-user-feedback-dev"
  to = module.managed_project.google_project.project
}

import {
  to = google_bigquery_dataset.govuk_feedback_processing_dw_s
  id = "projects/govuk-user-feedback-dev/datasets/govuk_feedback_processing_dw_s"
}

import {
  id = "projects/govuk-user-feedback-dev/datasets/govuk_feedback_processing_dw_s roles/bigquery.dataEditor serviceAccount:feedback-processing-dev@gds-bq-processing.iam.gserviceaccount.com"
  to = google_bigquery_dataset_iam_member.govuk_feedback_processing_dw_s_dataset_editor
}