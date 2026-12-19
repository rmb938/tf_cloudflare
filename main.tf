terraform {
  # Credentials come from GOOGLE_OAUTH_ACCESS_TOKEN (set by the workflows via Workload Identity
  # Federation).
  backend "gcs" {
    bucket = "rmb-lab-tf_cloudflare"
  }

  required_providers {
    cloudflare = {
      source  = "cloudflare/cloudflare"
      version = "2.11.0"
    }
  }
}
