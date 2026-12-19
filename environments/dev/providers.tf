terraform {
  required_version = ">= 1.12.2, < 2.0.0"

  required_providers {
    google = {
      source  = "hashicorp/google"
      version = "~> 8.7.0" # Or omit/adjust version as needed
    }
  }
  cloud {

    organization = "my-organization-asya"

    workspaces {
      name = "hcp-demo"
    }
  }
}

provider "google" {
  project     = var.project_id
  region      = var.region
  zone        = var.zone
  credentials = file("../../terraform-gcp-512604-457670135457.json")
}

