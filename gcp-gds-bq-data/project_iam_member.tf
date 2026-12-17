resource "google_project_iam_member" "data_engineer" {
  project = module.managed_project.project.project_id
  role    = module.data_engineer_custom_role.role_name
  member  = "group:gcp-gds-data-engineers@digital.cabinet-office.gov.uk"
}

resource "google_project_iam_member" "bigquery_advanced_users" {
  project = module.managed_project.project.project_id
  role    = module.bigquery_advanced_users_custom_role.role_name
  member  = "group:gcp-bigquery-advanced-users@digital.cabinet-office.gov.uk"
}
