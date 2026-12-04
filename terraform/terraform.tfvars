project_id = "terraform-atlantis-shivam-2026"
region     = "asia-south1"

subnetwork = "https://www.googleapis.com/compute/v1/projects/terraform-atlantis-shivam-2026/regions/asia-south1/subnetworks/default"

vms = [
  {
    name         = "nginx-web-01"
    machine_type = "e2-medium"
    zone         = "asia-south1-a"
  },
  {
    name         = "mongodb-db-01"
    machine_type = "e2-medium"
    zone         = "asia-south1-a"
  }
]
ansible_ssh_public_key = "ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAINqr3ONOZb/XtzB8KJ1AgjqP6yjoOMizNyNnB8q3AsfN atlantis-controller"