terraform {
  cloud {
    organization = "govuk"
    workspaces {
      project = "govuk-data-infrastructure"
      name    = "gcp-gds-social-data"
    }
  }

  required_providers {
    google = {
      source  = "hashicorp/google"
      version = "~> 8.12.0"
    }
  }

  required_version = "~> 1.17"
}

provider "google" {
  project = "gds-social-data"
}

module "managed_project" {
  source = "../modules/gcp-project-init"

  project_id   = "gds-social-data"
  project_name = "gds-social-data"

  project_owners = ["group:gcp-data-infrastructure-owners@digital.cabinet-office.gov.uk"]
  project_editors = [
    "group:gcp-data-infrastructure-editors@digital.cabinet-office.gov.uk",
    "group:gcp-gds-social-data-developers@digital.cabinet-office.gov.uk",
    "serviceAccount:1031179907628-compute@developer.gserviceaccount.com",
    "serviceAccount:gds-social-data@appspot.gserviceaccount.com",
  ]
  project_viewers = ["group:gcp-data-infrastructure-viewers@digital.cabinet-office.gov.uk"]
}

module "github_wif" {
  source            = "../modules/github-wif"
  project_id        = module.managed_project.project.project_id
  github_repository = "alphagov/govuk-social-data"
  sa_project_roles = [
    "roles/artifactregistry.writer",
    "roles/storage.objectUser",
  ]
}

resource "google_secret_manager_secret_iam_member" "composer_threads_token_writer" {
  project   = "gds-social-data"
  secret_id = "threads_long_lived_access_token"
  role      = "roles/secretmanager.secretVersionAdder"
  member    = google_service_account.composer_social_ingestion.member
}

module "scheduled_query_monitoring" {
  source = "../modules/scheduled-query-monitoring"

  project_id                      = "gds-social-data"
  notification_email_address      = data.google_secret_manager_secret_version.slack_alert_channel_email_address.secret_data
  documentation_link_display_name = "Social Media Visualisation Handover"
  documentation_link_url          = "https://gov-uk.atlassian.net/wiki/spaces/GIAT/pages/5824380930/Social+Media+Visualisation+Handover"
  allow_list = [
    "69780360-0000-2299-aa83-34c7e90726ab", # YouTube channel transfer, covered by data_transfer_errors in monitoring.tf
  ]
}
