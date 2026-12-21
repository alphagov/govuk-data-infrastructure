terraform {
  cloud {
    organization = "govuk"
    workspaces {
      project = "govuk-data-infrastructure"
      name    = "gcp-end-to-end-journeys"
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
  project = "end-to-end-journeys"
}

module "managed_project" {
  source = "../modules/gcp-project-init"

  project_id   = "end-to-end-journeys"
  project_name = "end-to-end-journeys"

  project_owners = [
    "group:gcp-data-infrastructure-owners@digital.cabinet-office.gov.uk",
    "user:john.byrne@digital.cabinet-office.gov.uk",
    "user:mohamed.bazibussuri@digital.cabinet-office.gov.uk",
  ]
  project_editors = [
    "group:gcp-data-infrastructure-editors@digital.cabinet-office.gov.uk",
    "serviceAccount:545890405086-compute@developer.gserviceaccount.com",
  ]
  project_viewers = ["group:gcp-data-infrastructure-viewers@digital.cabinet-office.gov.uk"]
}
