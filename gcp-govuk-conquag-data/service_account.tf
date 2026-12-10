resource "google_service_account" "conquag_pubsub_service_account" {
  account_id   = "conquag-pubsub-service-account"
  display_name = "conquag-pubsub-service-account"
}

resource "google_service_account" "conquag_zendesk_service_account" {
  account_id   = "conquag-zendesk"
  display_name = "conquag-zendesk"
  description  = "Service account for conquag project vertix ai and zendesk api"
}

resource "google_service_account" "zendesk_conquag" {
  account_id   = "zendesk-conquag"
  display_name = "zendesk_conquag"
}