resource "google_compute_address" "ipv4" {
	name = var.name
	region = var.region
	network_tier = "PREMIUM"
}

