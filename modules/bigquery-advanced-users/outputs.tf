output "role_name" {
  description = "Full resource name of the BigQuery Advanced Users custom role"
  value       = google_project_iam_custom_role.bigquery_advanced_users.name
}