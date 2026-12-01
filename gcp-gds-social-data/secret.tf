# Reads the Slack channel email the alerts post to, so it never appears in the code
data "google_secret_manager_secret_version" "slack_alert_channel_email_address" {
  project = "gds-social-data"
  secret  = "slack-alert-channel-email-address"
}
