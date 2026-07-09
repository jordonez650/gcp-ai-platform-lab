terraform {
  required_providers {
    google = {
      source  = "hashicorp/google"
      version = "~> 7.0"
    }
  }
}

provider "google" {
  project = "gcp-ai-infra-lab"
  region  = "us-central1"
}

module "network" {
  source = "../../modules/network"

  network_name = "ai-lab-vpc"
  subnet_name  = "ai-lab-subnet-us-central1"
  cidr         = "10.10.0.0/24"
  region       = "us-central1"
}

module "artifact_registry" {
  source = "../../modules/artifact-registry"

  region        = "us-central1"
  repository_id = "ai-lab-docker"
  description   = "Docker registry for GCP AI infrastructure lab"
}
