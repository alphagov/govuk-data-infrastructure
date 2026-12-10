terraform {
  cloud {
    organization = "govuk"
    workspaces {
      project = "govuk-data-infrastructure"
      name    = "gcp-govuk-conquag-data"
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
  project = "govuk-conquag-data"
}

module "managed_project" {
  source = "../modules/gcp-project-init"

  project_id   = "govuk-conquag-data"
  project_name = "GOV-UK Conquag Data"

  project_owners = ["group:gcp-data-infrastructure-owners@digital.cabinet-office.gov.uk"]
  project_editors = [
    "group:gcp-data-infrastructure-editors@digital.cabinet-office.gov.uk",
    "serviceAccount:419945323196-compute@developer.gserviceaccount.com",
    "serviceAccount:govuk-conquag-data@appspot.gserviceaccount.com",
  ]
  project_viewers = ["group:gcp-data-infrastructure-viewers@digital.cabinet-office.gov.uk"]
}
