data "google_compute_subnetwork" "demo_app_public_subnet" {
  name   = "demo-app-public-subnet-4821"
  region = var.gcp_region
}

data "google_compute_address" "demo_app_eip" {
  name   = "demo-app-eip-4821"
  region = var.gcp_region
}

data "google_compute_zones" "available" {
  region = var.gcp_region
  status = "UP"
}

data "google_compute_image" "ubuntu_2204" {
  family  = "ubuntu-2204-lts"
  project = "ubuntu-os-cloud"
}

resource "tls_private_key" "demo_app_key" {
  algorithm = "RSA"
  rsa_bits  = 4096
}

resource "local_sensitive_file" "demo_app_key_pem" {
  content         = tls_private_key.demo_app_key.private_key_pem
  filename        = "${path.module}/demo-app-key-4821.pem"
  file_permission = "0600"
}

resource "google_compute_instance" "demo_app_web_server" {
  name         = "demo-app-web-server-4821"
  machine_type = "e2-micro"
  zone         = data.google_compute_zones.available.names[0]

  tags = ["demo-app-web-sg-4821"]

  boot_disk {
    initialize_params {
      image = data.google_compute_image.ubuntu_2204.self_link
    }
  }

  network_interface {
    subnetwork = data.google_compute_subnetwork.demo_app_public_subnet.self_link

    access_config {
      nat_ip = data.google_compute_address.demo_app_eip.address
    }
  }

  metadata = {
    ssh-keys = "ubuntu:${trimspace(tls_private_key.demo_app_key.public_key_openssh)}"
  }

  labels = {
    stack = "compute"
  }
}

output "vm_public_ip" {
  description = "Public IP of the web server"
  value       = data.google_compute_address.demo_app_eip.address
}

output "ssh_command" {
  description = "SSH command to connect to the VM"
  value       = "ssh -i demo-app-key-4821.pem ubuntu@${data.google_compute_address.demo_app_eip.address}"
}