# Alerts on failed Data Transfer runs. YouTube is excluded here because its "no data yet" retries count as failed runs, and is covered by data_transfer_errors instead
module "scheduled_query_monitoring" {
  source                          = "../modules/scheduled-query-monitoring"
  project_id                      = "gds-social-data"
  notification_email_address      = data.google_secret_manager_secret_version.slack_alert_channel_email_address.secret_data
  documentation_link_display_name = "BigQuery Data Transfers"
  documentation_link_url          = "https://console.cloud.google.com/bigquery/transfers?project=gds-social-data"
  allow_list                      = ["69780360-0000-2299-aa83-34c7e90726ab"]
}

resource "google_monitoring_alert_policy" "data_transfer_errors" {
  project      = "gds-social-data"
  display_name = "Data Transfer error (YouTube included)"
  combiner     = "OR"

  conditions {
    display_name = "Data Transfer logged a warning or error"
    condition_matched_log {
      filter = <<-EOT
        resource.type="bigquery_dts_config"
        AND logName="projects/gds-social-data/logs/bigquerydatatransfer.googleapis.com%2Ftransfer_config"
        AND severity>=WARNING
        AND NOT jsonPayload.message:"No data available for the requested date"
        AND NOT jsonPayload.message:"No reports for reporting job"
        AND NOT jsonPayload.message:"no data was available for import"
      EOT
    }
  }

  alert_strategy {
    auto_close = "86400s"
    notification_rate_limit {
      period = "3600s"
    }
  }

  documentation {
    content   = "A BigQuery Data Transfer logged an error. Check the run history: https://console.cloud.google.com/bigquery/transfers?project=gds-social-data"
    mime_type = "text/markdown"
  }

  notification_channels = [module.scheduled_query_monitoring.notification_channel_name]
}

# Alerts when any Composer DAG run fails after its retries
resource "google_monitoring_alert_policy" "composer_dag_run_failed" {
  project      = "gds-social-data"
  display_name = "Composer DAG run failed"
  combiner     = "OR"

  conditions {
    display_name = "A DAG run failed"
    condition_threshold {
      filter          = "resource.type = \"cloud_composer_workflow\" AND metric.type = \"composer.googleapis.com/workflow/run_count\" AND metric.labels.state = \"failed\""
      comparison      = "COMPARISON_GT"
      threshold_value = 0
      duration        = "0s"
      aggregations {
        alignment_period     = "3600s"
        per_series_aligner   = "ALIGN_SUM"
        cross_series_reducer = "REDUCE_SUM"
        group_by_fields      = ["resource.label.workflow_name"]
      }
      trigger {
        count = 1
      }
    }
  }

  alert_strategy {
    auto_close = "86400s"
  }

  documentation {
    content   = "A social ingestion DAG failed. Check the run in Airflow: https://console.cloud.google.com/composer/environments/detail/europe-west2/social-ingestion-composer-airflow-3/monitoring?project=gds-social-data"
    mime_type = "text/markdown"
  }

  notification_channels = [module.scheduled_query_monitoring.notification_channel_name]
}

# Alerts when a Dataform workflow run ends in failure
resource "google_monitoring_alert_policy" "dataform_run_failed" {
  project      = "gds-social-data"
  display_name = "Dataform workflow run failed"
  combiner     = "OR"

  conditions {
    display_name = "Dataform workflow invocation failed"
    condition_matched_log {
      filter = "logName=\"projects/gds-social-data/logs/dataform.googleapis.com%2Fworkflow_invocation_completion\" AND jsonPayload.terminalState=\"FAILED\""
    }
  }

  alert_strategy {
    auto_close = "86400s"
    notification_rate_limit {
      period = "3600s"
    }
  }

  documentation {
    content   = "The social-media-ingestion Dataform run failed. Check the workflow execution logs: https://console.cloud.google.com/bigquery/dataform?project=gds-social-data"
    mime_type = "text/markdown"
  }

  notification_channels = [module.scheduled_query_monitoring.notification_channel_name]
}
