resource "google_service_account" "conquag_pubsub_service_account" {
  account_id   = "conquag-pubsub-service-account"
  display_name = "Conquag PubSub Service Account"
}

resource "google_service_account" "conquag_zendesk_service_account" {
  account_id   = "conquag-zendesk"
  display_name = "Conquag Zendesk Service Account"
}

resource "google_service_account" "custom_zendesk_dataform_service_account" {
  account_id   = "conquag-zendesk-dataform"
  display_name = "Conquag Zendesk Dataform Service Account"
}