terraform {
  required_version = ">= 1.5.0"

  backend "gcs" {
    bucket = "cis410-sayed-bucket"
    prefix = "terraform/week8"
  }

  required_providers {
    google = {
      source  = "hashicorp/google"
      version = "~> 6.0"
    }
  }
}

provider "google" {
  project = var.project_id
  region  = var.region
}

resource "google_cloud_run_v2_service" "flask_app" {
  name     = "cis410-flask-app"
  location = var.region

  template {
    containers {
      image = var.image_url

      ports {
        container_port = 5000
      }

      env {
        name  = "ENVIRONMENT"
        value = "cloudrun"
      }
    }

    scaling {
      min_instance_count = 0
      max_instance_count = 2
    }
  }
}

resource "google_cloud_run_v2_service_iam_member" "public_access" {
  location = google_cloud_run_v2_service.flask_app.location
  name     = google_cloud_run_v2_service.flask_app.name
  role     = "roles/run.invoker"
  member   = "allUsers"
}

output "cloud_run_url" {
  value = google_cloud_run_v2_service.flask_app.uri
}
