resource "google_compute_instance" "vm" {
  name         = var.vm_name
  machine_type = var.machine_type
  zone         = var.zone

  boot_disk {
    initialize_params {
      image  = "ubuntu-os-cloud/ubuntu-2404-lts-amd64"
      size   = 20
      type   = "pd-ssd"
      resource_policies = [
        google_compute_resource_policy.daily_snapshot.id
      ]
    }
  }

  network_interface {
    network    = var.network_id
    subnetwork = var.subnet_id

    access_config {
      nat_ip       = var.static_ip
      network_tier = "PREMIUM"
    }
  }

  metadata = {
    ssh-keys = "ubuntu:${var.public_key}"
  }

  service_account {
    scopes = ["cloud-platform"]
  }

  allow_stopping_for_update = true
}



