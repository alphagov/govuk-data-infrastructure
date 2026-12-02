resource "google_service_account" "composer_social_ingestion" {
  account_id   = "composer-social-ingestion"
  display_name = "Composer Social Media Ingestion"
}
