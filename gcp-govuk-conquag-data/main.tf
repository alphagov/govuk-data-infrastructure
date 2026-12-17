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