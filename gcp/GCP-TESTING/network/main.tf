resource "google_compute_network" "demo_app_vpc" {
  name                    = "demo-app-vpc-4821"
  auto_create_subnetworks = false
}

resource "google_compute_subnetwork" "demo_app_public_subnet" {
  name          = "demo-app-public-subnet-4821"
  ip_cidr_range = "10.0.1.0/24"
  region        = var.gcp_region
  network       = google_compute_network.demo_app_vpc.id
}

resource "google_compute_firewall" "demo_app_web_sg" {
  name      = "demo-app-web-sg-4821"
  network   = google_compute_network.demo_app_vpc.name
  direction = "INGRESS"

  allow {
    protocol = "tcp"
    ports    = ["80", "22"]
  }

  source_ranges = ["0.0.0.0/0"]
  target_tags   = ["demo-app-web-sg-4821"]
}

resource "google_compute_address" "demo_app_eip" {
  name         = "demo-app-eip-4821"
  region       = var.gcp_region
  address_type = "EXTERNAL"
}

data "google_compute_zones" "available" {
  region = var.gcp_region
  status = "UP"
}

output "network_name" {
  value = google_compute_network.demo_app_vpc.name
}

output "network_id" {
  value = google_compute_network.demo_app_vpc.id
}

output "subnetwork_name" {
  value = google_compute_subnetwork.demo_app_public_subnet.name
}

output "subnetwork_id" {
  value = google_compute_subnetwork.demo_app_public_subnet.id
}

output "firewall_name" {
  value = google_compute_firewall.demo_app_web_sg.name
}

output "firewall_target_tag" {
  value = "demo-app-web-sg-4821"
}

output "external_ip_name" {
  value = google_compute_address.demo_app_eip.name
}

output "external_ip_address" {
  value = google_compute_address.demo_app_eip.address
}

output "available_zones" {
  value = data.google_compute_zones.available.names
}