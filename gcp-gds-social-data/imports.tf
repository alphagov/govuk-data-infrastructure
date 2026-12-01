import {
  id = "gds-social-data"
  to = module.managed_project.google_project.project
}

import {
  id = "projects/gds-social-data/secrets/slack-alert-channel-email-address"
  to = google_secret_manager_secret.slack_alert_channel_email_address
}

import {
  id = "projects/gds-social-data/serviceAccounts/composer-social-ingestion@gds-social-data.iam.gserviceaccount.com"
  to = google_service_account.composer_social_ingestion
}
