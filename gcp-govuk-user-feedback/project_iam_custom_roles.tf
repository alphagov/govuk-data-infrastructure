module "data_engineer_custom_role" {
  source = "../modules/gds-data-eng-role"

  project_id = google_project.project.project_id
}