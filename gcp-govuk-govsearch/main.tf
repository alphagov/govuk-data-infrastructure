terraform {
  cloud {
    organization = "govuk"
    workspaces {
      project = "govuk-data-infrastructure"
      name    = "gcp-govuk-govsearch"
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
  project = "govuk-govsearch"
}

resource "google_project" "project" {
  name            = "govuk-govsearch"
  project_id      = "govuk-govsearch"
}
