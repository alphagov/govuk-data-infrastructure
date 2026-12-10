import {
  id = "govuk-conquag-data"
  to = module.managed_project.google_project.project
}

import {
  id = "projects/govuk-conquag-data/serviceAccounts/conquag-pubsub-service-account@govuk-conquag-data.iam.gserviceaccount.com"
  to = google_service_account.conquag_pubsub_service_account
}

import {
  id = "projects/govuk-conquag-data/serviceAccounts/conquag-zendesk@govuk-conquag-data.iam.gserviceaccount.com"
  to = google_service_account.conquag_zendesk_service_account
}

import {
  id = "projects/govuk-conquag-data/serviceAccounts/zendesk-conquag@govuk-conquag-data.iam.gserviceaccount.com"
  to = google_service_account.zendesk_conquag
}