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
