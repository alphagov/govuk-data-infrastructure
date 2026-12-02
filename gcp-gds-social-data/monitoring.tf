# Alerts on real Data Transfer errors, ignoring the "no data yet" retries the YouTube transfer logs every day
resource "google_monitoring_alert_policy" "data_transfer_errors" {
  project      = "gds-social-data"
  display_name = "CRITICAL: Data Transfer Error"
  combiner     = "OR"
  severity     = "CRITICAL"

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
    notification_rate_limit {
      period = "3600s"
    }
    auto_close = "86400s"
  }

  documentation {
    content   = "A BigQuery Data Transfer in gds-social-data logged an error. Check the transfer's run history in BigQuery > Data transfers."
    mime_type = "text/markdown"
    subject   = "Social Data Monitoring Alert"

    links {
      display_name = "Social Media Visualisation Handover"
      url          = "https://gov-uk.atlassian.net/wiki/spaces/GIAT/pages/5824380930/Social+Media+Visualisation+Handover"
    }
  }

  notification_channels = [module.scheduled_query_monitoring.notification_channel_name]
}

# Alerts when any Composer DAG run fails after its retries
resource "google_monitoring_alert_policy" "composer_dag_run_failed" {
  project      = "gds-social-data"
  display_name = "CRITICAL: Composer DAG Run Failed"
  combiner     = "OR"
  severity     = "CRITICAL"

  conditions {
    display_name = "A DAG run failed"
    condition_threshold {
      filter          = "resource.type = \"cloud_composer_workflow\" AND metric.type = \"composer.googleapis.com/workflow/run_count\" AND metric.labels.state = \"failed\""
      comparison      = "COMPARISON_GT"
      threshold_value = 0
      duration        = "0s"

      trigger {
        count = 1
      }

      aggregations {
        alignment_period     = "3600s"
        per_series_aligner   = "ALIGN_SUM"
        cross_series_reducer = "REDUCE_SUM"
        group_by_fields      = ["resource.label.workflow_name"]
      }
    }
  }

  alert_strategy {
    auto_close = "86400s"
  }

  documentation {
    content   = "A social ingestion DAG in social-ingestion-composer-airflow-3 failed. Check the run in the Airflow UI."
    mime_type = "text/markdown"
    subject   = "Social Data Monitoring Alert"

    links {
      display_name = "Social Media Visualisation Handover"
      url          = "https://gov-uk.atlassian.net/wiki/spaces/GIAT/pages/5824380930/Social+Media+Visualisation+Handover"
    }
  }

  notification_channels = [module.scheduled_query_monitoring.notification_channel_name]
}

# Alerts when a Dataform workflow run ends in failure
resource "google_monitoring_alert_policy" "dataform_run_failed" {
  project      = "gds-social-data"
  display_name = "CRITICAL: Dataform Run Failed"
  combiner     = "OR"
  severity     = "CRITICAL"

  conditions {
    display_name = "Dataform workflow invocation failed"
    condition_matched_log {
      filter = "logName=\"projects/gds-social-data/logs/dataform.googleapis.com%2Fworkflow_invocation_completion\" AND jsonPayload.terminalState=\"FAILED\""
    }
  }

  alert_strategy {
    notification_rate_limit {
      period = "3600s"
    }
    auto_close = "86400s"
  }

  documentation {
    content   = "The social-media-ingestion Dataform run failed. Check the workflow execution logs in Dataform."
    mime_type = "text/markdown"
    subject   = "Social Data Monitoring Alert"

    links {
      display_name = "Social Media Visualisation Handover"
      url          = "https://gov-uk.atlassian.net/wiki/spaces/GIAT/pages/5824380930/Social+Media+Visualisation+Handover"
    }
  }

  notification_channels = [module.scheduled_query_monitoring.notification_channel_name]
}
