terraform {
  required_version = ">= 1.5.0"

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

module "compute" {
  source = "git::https://github.com/Rudra3-spec/terraform-gcp-modules.git//compute?ref=main"

  project_id             = var.project_id
  subnetwork             = var.subnetwork
  vms                    = var.vms
  ansible_ssh_public_key = var.ansible_ssh_public_key
}