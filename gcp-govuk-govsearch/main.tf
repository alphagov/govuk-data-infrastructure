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

module "managed_project" {
  source = "../modules/gcp-project-init"

  project_id   = "govuk-govsearch"
  project_name = "govuk-govsearch"
}
